from flask import Blueprint, request, jsonify
from werkzeug.security import generate_password_hash, check_password_hash
from flask_jwt_extended import create_access_token

from app.extensions import db
from app.models.user import User

auth_bp = Blueprint("auth", __name__)


@auth_bp.route("/register", methods=["POST"])
def register():

    data = request.get_json()

    if not data:
        return jsonify({
            "success": False,
            "message": "Request tidak valid."
        }), 400

    name = data.get("name")
    email = data.get("email")
    password = data.get("password")
    phone = data.get("phone", "")
    address = data.get("address", "")

    # Cek email sudah terdaftar
    if User.query.filter_by(email=email).first():
        return jsonify({
            "success": False,
            "message": "Email sudah digunakan."
        }), 400

    # Hash password
    hashed_password = generate_password_hash(password)

    user = User(
        name=name,
        email=email,
        password=hashed_password,
        phone=phone,
        address=address
    )

    db.session.add(user)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Registrasi berhasil."
    }), 201

@auth_bp.route("/google-login", methods=["POST"])
def google_login():

    print("===== GOOGLE LOGIN =====")
    
    data = request.get_json()

    if not data:
        return jsonify({
            "success": False,
            "message": "Request tidak valid."
        }), 400

    email = data.get("email")
    name = data.get("name")
    google_id = data.get("google_id")

    if not email or not google_id:
        return jsonify({
            "success": False,
            "message": "Data Google tidak lengkap."
        }), 400

    # ==========================
    # Cek apakah user sudah ada
    # ==========================

    user = User.query.filter_by(email=email).first()

    # ==========================
    # Belum ada → Register otomatis
    # ==========================

    if not user:

        user = User(
            name=name,
            email=email,
            google_id=google_id,
            password="",
            phone="",
            address=""
        )

        db.session.add(user)
        db.session.commit()

    # ==========================
    # Sudah ada tetapi belum punya google_id
    # ==========================

    elif not user.google_id:

        user.google_id = google_id
        db.session.commit()

    # ==========================
    # Generate JWT
    # ==========================

    access_token = create_access_token(identity=str(user.id))

    return jsonify({
        "success": True,
        "message": "Login Google berhasil.",
        "access_token": access_token,
        "user": user.to_dict()
    }), 200

@auth_bp.route("/login", methods=["POST"])
def login():

    data = request.get_json()

    email = data.get("email")
    password = data.get("password")

    user = User.query.filter_by(email=email).first()

    if not user:
        return jsonify({
            "success": False,
            "message": "Email tidak ditemukan."
        }), 404

    if not check_password_hash(user.password, password):
        return jsonify({
            "success": False,
            "message": "Password salah."
        }), 401

    access_token = create_access_token(identity=str(user.id))

    return jsonify({
        "success": True,
        "message": "Login berhasil.",
        "access_token": access_token,
        "user": user.to_dict()
    })