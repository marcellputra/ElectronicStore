from flask import Blueprint, request, jsonify, current_app
from flask_jwt_extended import jwt_required, get_jwt_identity

from werkzeug.utils import secure_filename
from werkzeug.security import (
    check_password_hash,
    generate_password_hash,
)

import os
import uuid

from app.extensions import db
from app.models.user import User

profile_bp = Blueprint("profile", __name__)


# ==================================================
# GET PROFILE
# ==================================================
@profile_bp.route("/profile", methods=["GET"])
@jwt_required()
def get_profile():

    user_id = get_jwt_identity()

    user = User.query.get(int(user_id))

    if user is None:
        return jsonify({
            "success": False,
            "message": "User tidak ditemukan."
        }), 404

    return jsonify({
        "success": True,
        "user": user.to_dict()
    })


# ==================================================
# UPDATE PROFILE
# ==================================================
@profile_bp.route("/profile", methods=["PUT"])
@jwt_required()
def update_profile():

    user_id = get_jwt_identity()

    user = User.query.get(int(user_id))

    if user is None:
        return jsonify({
            "success": False,
            "message": "User tidak ditemukan."
        }), 404

    data = request.get_json()

    user.name = data.get("name", user.name)
    user.phone = data.get("phone", user.phone)

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Profil berhasil diperbarui.",
        "user": user.to_dict()
    })


# ==================================================
# UPLOAD FOTO PROFIL
# ==================================================
@profile_bp.route("/profile/photo", methods=["POST"])
@jwt_required()
def upload_photo():

    user_id = get_jwt_identity()

    user = User.query.get(int(user_id))

    if user is None:
        return jsonify({
            "success": False,
            "message": "User tidak ditemukan."
        }), 404

    # ----------------------------
    # Cek file
    # ----------------------------

    if "photo" not in request.files:
        return jsonify({
            "success": False,
            "message": "File foto tidak ditemukan."
        }), 400

    file = request.files["photo"]

    if file.filename == "":
        return jsonify({
            "success": False,
            "message": "Silakan pilih foto."
        }), 400

    # ----------------------------
    # Validasi ekstensi
    # ----------------------------

    extension = file.filename.rsplit(".", 1)[1].lower()

    if extension not in current_app.config["ALLOWED_EXTENSIONS"]:
        return jsonify({
            "success": False,
            "message": "Format file harus JPG, JPEG atau PNG."
        }), 400

    # ----------------------------
    # Folder upload
    # uploads/profile/
    # ----------------------------

    upload_folder = os.path.join(
        current_app.config["UPLOAD_FOLDER"],
        "profile",
    )

    os.makedirs(upload_folder, exist_ok=True)

    # ----------------------------
    # Hapus foto lama
    # ----------------------------

    if user.photo:

        old_file = os.path.join(
            upload_folder,
            user.photo,
        )

        if os.path.exists(old_file):
            os.remove(old_file)

    # ----------------------------
    # Simpan foto baru
    # ----------------------------

    filename = f"{uuid.uuid4()}.{extension}"

    filepath = os.path.join(
        upload_folder,
        filename,
    )

    file.save(filepath)

    # ----------------------------
    # Simpan nama file ke database
    # ----------------------------

    user.photo = filename

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Foto profil berhasil diperbarui.",
        "user": user.to_dict()
    })

# ==========================
# DELETE FOTO PROFIL
# ==========================
@profile_bp.route("/profile/photo", methods=["DELETE"])
@jwt_required()
def delete_photo():

    user_id = get_jwt_identity()

    user = User.query.get(user_id)

    if not user:
        return jsonify({
            "success": False,
            "message": "User tidak ditemukan."
        }), 404

    # Jika tidak ada foto
    if not user.photo:
        return jsonify({
            "success": False,
            "message": "Foto profil tidak ditemukan."
        }), 404

    upload_folder = os.path.join(
        current_app.config["UPLOAD_FOLDER"],
        "profile"
    )

    photo_path = os.path.join(
        upload_folder,
        user.photo
    )

    # Hapus file jika ada
    if os.path.exists(photo_path):
        os.remove(photo_path)

    # Hapus nama file dari database
    user.photo = None

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Foto profil berhasil dihapus.",
        "user": user.to_dict()
    })

# ==========================
# CHANGE PASSWORD
# ==========================
@profile_bp.route("/change-password", methods=["PUT"])
@jwt_required()
def change_password():

    user_id = get_jwt_identity()

    user = User.query.get(user_id)

    if not user:
        return jsonify({
            "success": False,
            "message": "User tidak ditemukan."
        }), 404

    data = request.get_json()

    old_password = data.get("old_password")
    new_password = data.get("new_password")

    if not old_password or not new_password:
        return jsonify({
            "success": False,
            "message": "Password lama dan password baru wajib diisi."
        }), 400

    # Akun Google tidak memiliki password lokal
    if user.password is None:
        return jsonify({
            "success": False,
            "message": "Akun Google tidak dapat mengubah password."
        }), 400

    # Cek password lama
    if not check_password_hash(user.password, old_password):
        return jsonify({
            "success": False,
            "message": "Password lama salah."
        }), 400

    # Password baru minimal 8 karakter
    if len(new_password) < 8:
        return jsonify({
            "success": False,
            "message": "Password baru minimal 8 karakter."
        }), 400

    # Password baru tidak boleh sama
    if check_password_hash(user.password, new_password):
        return jsonify({
            "success": False,
            "message": "Password baru tidak boleh sama dengan password lama."
        }), 400

    # Simpan password baru
    user.password = generate_password_hash(new_password)

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Password berhasil diubah."
    })