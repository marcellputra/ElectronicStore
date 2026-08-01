from flask import Blueprint, request, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity
from datetime import datetime

from app.extensions import db

from app.models.cart import Cart
from app.models.order import Order
from app.models.order_item import OrderItem
from app.models.address import Address
from app.models.payment import Payment
from app.models.product import Product

order_bp = Blueprint("order", __name__)


# =====================================================
# CHECKOUT
# =====================================================
@order_bp.route("/checkout", methods=["POST"])
@jwt_required()
def checkout():

    user_id = int(get_jwt_identity())

    data = request.get_json()

    address_id = data.get("address_id")

    if not address_id:
        return jsonify({
            "success": False,
            "message": "Alamat wajib dipilih."
        }), 400

    address = Address.query.filter_by(
        id=address_id,
        user_id=user_id
    ).first()

    if not address:
        return jsonify({
            "success": False,
            "message": "Alamat tidak ditemukan."
        }), 404

    buy_now_product_id = data.get("buy_now_product_id")
    buy_now_quantity = data.get("buy_now_quantity", 1)

    carts = []
    buy_now_item = None

    if buy_now_product_id:
        product = Product.query.get(buy_now_product_id)
        if not product:
            return jsonify({
                "success": False,
                "message": "Produk tidak ditemukan."
            }), 404
            
        buy_now_item = {
            "product_id": product.id,
            "quantity": int(buy_now_quantity),
            "price": product.price
        }
        total = float(product.price) * int(buy_now_quantity)
    else:
        carts = Cart.query.filter_by(user_id=user_id).all()
        if not carts:
            return jsonify({
                "success": False,
                "message": "Keranjang masih kosong."
            }), 400
            
        total = 0
        for cart in carts:
            total += float(cart.product.price) * cart.quantity

    invoice = "INV" + datetime.now().strftime("%Y%m%d%H%M%S")

    payment_method = data.get("payment_method")

    order = Order(
        user_id=user_id,
        invoice=invoice,

        recipient_name=address.recipient_name,
        phone=address.phone,
        address=address.address,

        latitude=address.latitude,
        longitude=address.longitude,

        total=total,
        payment_method=payment_method,
        status="Belum Bayar"
    )

    db.session.add(order)
    db.session.flush()

    if buy_now_item:
        item = OrderItem(
            order_id=order.id,
            product_id=buy_now_item["product_id"],
            quantity=buy_now_item["quantity"],
            price=buy_now_item["price"],
            subtotal=total
        )
        db.session.add(item)
    else:
        for cart in carts:
            subtotal = float(cart.product.price) * cart.quantity
            item = OrderItem(
                order_id=order.id,
                product_id=cart.product_id,
                quantity=cart.quantity,
                price=cart.product.price,
                subtotal=subtotal
            )
            db.session.add(item)

    if payment_method == "COD":
        payment = Payment(
            order_id=order.id,
            payment_method="COD",
            proof_image="COD",
            status="Diterima",
            payment_date=datetime.now()
        )
        order.status = "Dikemas"
        db.session.add(payment)

    for cart in carts:
        db.session.delete(cart)

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Checkout berhasil.",
        "data": {
            "order_id": order.id,
            "invoice": order.invoice,
            "status": order.status,
            "total": float(order.total)
        }
    }), 201


# =====================================================
# LIST ORDER
# =====================================================
@order_bp.route("/orders", methods=["GET"])
@jwt_required()
def get_orders():

    user_id = int(get_jwt_identity())

    orders = (
        Order.query
        .filter_by(user_id=user_id)
        .order_by(Order.created_at.desc())
        .all()
    )

    data = []

    for order in orders:

        data.append({
            "id": order.id,
            "invoice": order.invoice,
            "recipient_name": order.recipient_name,
            "phone": order.phone,
            "address": order.address,
            "latitude": float(order.latitude) if order.latitude else None,
            "longitude": float(order.longitude) if order.longitude else None,
            "status": order.status,
            "total": float(order.total),
            "created_at": order.created_at.strftime("%Y-%m-%d %H:%M:%S"),
            "items": [
                item.to_dict()
                for item in order.items
            ]
        })

    return jsonify({
        "success": True,
        "data": data
    }), 200


# =====================================================
# DETAIL ORDER
# =====================================================
@order_bp.route("/orders/<int:order_id>", methods=["GET"])
@jwt_required()
def get_order_detail(order_id):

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

    return jsonify({
        "success": True,
        "data": {

            "id": order.id,
            "invoice": order.invoice,

            "recipient_name": order.recipient_name,
            "phone": order.phone,
            "address": order.address,

            "latitude": float(order.latitude) if order.latitude else None,
            "longitude": float(order.longitude) if order.longitude else None,

            "status": order.status,
            "payment_method": order.payment_method,

            "total": float(order.total),

            "created_at": order.created_at.strftime(
                "%Y-%m-%d %H:%M:%S"
            ),

            "items": [
                item.to_dict()
                for item in order.items
            ],

            "payment":
                order.payment.to_dict()
                if order.payment
                else None
        }
    }), 200