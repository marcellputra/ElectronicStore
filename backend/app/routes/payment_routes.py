from flask import Blueprint, request, jsonify, current_app
from flask_jwt_extended import jwt_required, get_jwt_identity
from werkzeug.utils import secure_filename

import os
from datetime import datetime

from app.extensions import db
from app.models.order import Order
from app.models.payment import Payment

payment_bp = Blueprint("payment", __name__)


# ==========================================================
# VALIDASI EXTENSION FILE
# ==========================================================
def allowed_file(filename):
    return (
        "." in filename
        and filename.rsplit(".", 1)[1].lower()
        in current_app.config["ALLOWED_EXTENSIONS"]
    )


# ==========================================================
# UPLOAD BUKTI PEMBAYARAN
# ==========================================================
@payment_bp.route("/payment", methods=["POST"])
@jwt_required()
def upload_payment():

    user_id = int(get_jwt_identity())

    order_id = request.form.get("order_id")
    payment_method = request.form.get("payment_method")
    proof_image = request.files.get("proof_image")

    if not order_id or not payment_method or not proof_image:
        return jsonify({
            "success": False,
            "message": "Semua data wajib diisi."
        }), 400

    if not allowed_file(proof_image.filename):
        return jsonify({
            "success": False,
            "message": "Format file tidak didukung."
        }), 400

    order = Order.query.filter_by(
        id=order_id,
        user_id=user_id
    ).first()

    if not order:
        return jsonify({
            "success": False,
            "message": "Order tidak ditemukan."
        }), 404

    if order.status != "Belum Bayar":
        return jsonify({
            "success": False,
            "message": "Order tidak dapat diupload lagi."
        }), 400

    payment = Payment.query.filter_by(
        order_id=order.id
    ).first()

    if payment:
        return jsonify({
            "success": False,
            "message": "Bukti pembayaran sudah pernah diupload."
        }), 400

    filename = secure_filename(proof_image.filename)

    filename = (
        datetime.now().strftime("%Y%m%d%H%M%S")
        + "_"
        + filename
    )

    upload_path = os.path.join(
        current_app.config["UPLOAD_FOLDER"],
        "payments"
    )

    os.makedirs(upload_path, exist_ok=True)

    proof_image.save(
        os.path.join(upload_path, filename)
    )

    payment = Payment(  # pyrefly: ignore [unexpected-keyword]
        order_id=order.id,
        payment_method=payment_method,
        proof_image=filename,
        payment_date=datetime.now(),
        status="Menunggu"
    )

    db.session.add(payment)

    # ubah status order
    order.status = "Menunggu Verifikasi"

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Bukti pembayaran berhasil diupload.",
        "data": {
            "payment": payment.to_dict(),
            "order_status": order.status
        }
    }), 201


# ==========================================================
# DETAIL PEMBAYARAN
# ==========================================================
@payment_bp.route("/payment/<int:order_id>", methods=["GET"])
@jwt_required()
def get_payment(order_id):

    user_id = int(get_jwt_identity())

    order = Order.query.filter_by(
        id=order_id,
        user_id=user_id
    ).first()

    if not order:
        return jsonify({
            "success": False,
            "message": "Order tidak ditemukan."
        }), 404

    payment = Payment.query.filter_by(
        order_id=order.id
    ).first()

    if not payment:
        return jsonify({
            "success": False,
            "message": "Data pembayaran tidak ditemukan."
        }), 404

    return jsonify({
        "success": True,
        "data": payment.to_dict()
    }), 200


# ==========================================================
# VERIFIKASI PEMBAYARAN (ADMIN)
# ==========================================================
@payment_bp.route("/payment/<int:payment_id>", methods=["PUT"])
@jwt_required()
def verify_payment(payment_id):

    payment = db.session.get(Payment, payment_id)

    if not payment:
        return jsonify({
            "success": False,
            "message": "Data pembayaran tidak ditemukan."
        }), 404

    data = request.get_json()

    status = data.get("status")

    if status not in [
        "Menunggu",
        "Diterima",
        "Ditolak"
    ]:
        return jsonify({
            "success": False,
            "message": "Status tidak valid."
        }), 400

    payment.status = status

    if status == "Diterima":
        payment.order.status = "Dikemas"

    elif status == "Ditolak":
        payment.order.status = "Belum Bayar"

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Status pembayaran berhasil diperbarui.",
        "data": {
            "payment": payment.to_dict(),
            "order_status": payment.order.status
        }
    }), 200