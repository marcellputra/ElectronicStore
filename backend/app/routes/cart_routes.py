from flask import Blueprint, request, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity

from app.extensions import db
from app.models.cart import Cart
from app.models.product import Product

cart_bp = Blueprint("cart", __name__)

@cart_bp.route("/cart", methods=["POST"])
@jwt_required()
def add_to_cart():

    user_id = int(get_jwt_identity())

    data = request.get_json()

    product_id = data.get("product_id")
    quantity = data.get("quantity", 1)

    # Cek apakah produk ada
    product = product = db.session.get(Product, product_id)

    if not product:
        return jsonify({
            "success": False,
            "message": "Produk tidak ditemukan."
        }), 404

    # Cek apakah produk sudah ada di cart user
    cart = Cart.query.filter_by(
        user_id=user_id,
        product_id=product_id
    ).first()

    if cart:
        cart.quantity += quantity
    else:
        cart = Cart(
            user_id=user_id,
            product_id=product_id,
            quantity=quantity
        )
        db.session.add(cart)

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Produk berhasil ditambahkan ke keranjang."
    })

@cart_bp.route("/cart", methods=["GET"])
@jwt_required()
def get_cart():

    user_id = int(get_jwt_identity())

    carts = Cart.query.filter_by(user_id=user_id).all()

    return jsonify({
        "success": True,
        "data": [cart.to_dict() for cart in carts]
    })

@cart_bp.route("/cart/<int:id>", methods=["PUT"])
@jwt_required()
def update_cart(id):

    user_id = int(get_jwt_identity())

    cart = Cart.query.filter_by(
        id=id,
        user_id=user_id
    ).first()

    if not cart:
        return jsonify({
            "success": False,
            "message": "Data cart tidak ditemukan."
        }), 404

    data = request.get_json()

    quantity = data.get("quantity")

    if quantity is None or quantity < 1:
        return jsonify({
            "success": False,
            "message": "Quantity minimal 1."
        }), 400

    cart.quantity = quantity

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Quantity berhasil diperbarui.",
        "data": cart.to_dict()
    })

@cart_bp.route("/cart/<int:id>", methods=["DELETE"])
@jwt_required()
def delete_cart(id):

    user_id = int(get_jwt_identity())

    cart = Cart.query.filter_by(
        id=id,
        user_id=user_id
    ).first()

    if not cart:
        return jsonify({
            "success": False,
            "message": "Data cart tidak ditemukan."
        }), 404

    db.session.delete(cart)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Produk berhasil dihapus dari keranjang."
    })