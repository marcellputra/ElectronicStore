from flask import Blueprint, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity
from app.models.address import Address
from flask import Blueprint, jsonify, request
from app.extensions import db

address_bp = Blueprint("address", __name__)


@address_bp.route("/addresses", methods=["GET"])
@jwt_required()
def get_addresses():

    user_id = int(get_jwt_identity())

    addresses = Address.query.filter_by(
        user_id=user_id
    ).all()

    return jsonify({
        "success": True,
        "data": [
            address.to_dict()
            for address in addresses
        ]
    }), 200

@address_bp.route("/addresses", methods=["POST"])
@jwt_required()
def create_address():

    user_id = int(get_jwt_identity())

    data = request.get_json()

    address = Address(
        user_id=user_id,
        recipient_name=data["recipient_name"],
        phone=data["phone"],
        address=data["address"],
        latitude=data.get("latitude"),
        longitude=data.get("longitude"),
    )

    db.session.add(address)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Alamat berhasil ditambahkan",
        "data": address.to_dict()
    }), 201

@address_bp.route("/addresses/<int:id>", methods=["PUT"])
@jwt_required()
def update_address(id):

    user_id = int(get_jwt_identity())

    # Cari alamat milik user
    address = Address.query.filter_by(
        id=id,
        user_id=user_id
    ).first()

    if not address:
        return jsonify({
            "success": False,
            "message": "Alamat tidak ditemukan."
        }), 404

    data = request.get_json()

    address.recipient_name = data["recipient_name"]
    address.phone = data["phone"]
    address.address = data["address"]
    address.latitude = data.get("latitude")
    address.longitude = data.get("longitude")

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Alamat berhasil diperbarui.",
        "data": address.to_dict()
    }), 200

@address_bp.route("/addresses/<int:id>", methods=["DELETE"])
@jwt_required()
def delete_address(id):

    user_id = int(get_jwt_identity())

    address = Address.query.filter_by(
        id=id,
        user_id=user_id
    ).first()

    if not address:
        return jsonify({
            "success": False,
            "message": "Alamat tidak ditemukan"
        }), 404

    db.session.delete(address)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Alamat berhasil dihapus"
    }), 200