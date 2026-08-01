from flask import Blueprint, request, jsonify, current_app
from flask_jwt_extended import create_access_token, jwt_required
from werkzeug.security import check_password_hash
from sqlalchemy import func

from werkzeug.utils import secure_filename
import os
from datetime import datetime

from app.extensions import db

from app.models.admin import Admin
from app.models.user import User
from app.models.category import Category
from app.models.product import Product
from app.models.order import Order
from app.models.payment import Payment
from app.models.order_item import OrderItem

admin_bp = Blueprint("admin", __name__)

def allowed_file(filename):

    return (
        "." in filename
        and
        filename.rsplit(".", 1)[1].lower()
        in current_app.config["ALLOWED_EXTENSIONS"]
    )

@admin_bp.route("/admin/login", methods=["POST"])
def admin_login():

    data = request.get_json()

    email = data.get("email")
    password = data.get("password")

    if not email or not password:
        return jsonify({
            "success": False,
            "message": "Email dan password wajib diisi."
        }), 400

    admin = Admin.query.filter_by(email=email).first()

    if not admin:
        return jsonify({
            "success": False,
            "message": "Email atau password salah."
        }), 401

    if not check_password_hash(admin.password, password):
        return jsonify({
            "success": False,
            "message": "Email atau password salah."
        }), 401

    token = create_access_token(identity=str(admin.id))

    return jsonify({
        "success": True,
        "message": "Login admin berhasil.",
        "token": token,
        "admin": admin.to_dict()
    }), 200

@admin_bp.route("/admin/dashboard", methods=["GET"])
@jwt_required()
def dashboard():

    total_users = User.query.count()

    total_categories = Category.query.count()

    total_products = Product.query.count()

    total_orders = Order.query.count()

    total_income = (
        db.session.query(func.sum(Order.total))
        .filter(Order.status != "Dibatalkan")
        .scalar()
        or 0
    )

    return jsonify({
        "success": True,
        "data": {
            "total_users": total_users,
            "total_categories": total_categories,
            "total_products": total_products,
            "total_orders": total_orders,
            "total_income": float(total_income)
        }
    }), 200

@admin_bp.route("/admin/categories", methods=["GET"])
@jwt_required()
def get_categories():

    categories = Category.query.all()

    return jsonify({
        "success": True,
        "data": [category.to_dict() for category in categories]
    }), 200

@admin_bp.route("/admin/categories", methods=["POST"])
@jwt_required()
def create_category():

    data = request.get_json()

    name = data.get("name")

    if not name:
        return jsonify({
            "success": False,
            "message": "Nama kategori wajib diisi."
        }), 400

    category = Category.query.filter_by(name=name).first()

    if category:
        return jsonify({
            "success": False,
            "message": "Kategori sudah ada."
        }), 400

    new_category = Category(
        name=name,
        created_at=datetime.now()
    )

    db.session.add(new_category)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Kategori berhasil ditambahkan.",
        "data": new_category.to_dict()
    }), 201

@admin_bp.route("/admin/categories/<int:id>", methods=["PUT"])
@jwt_required()
def update_category(id):

    category = Category.query.get(id)

    if not category:
        return jsonify({
            "success": False,
            "message": "Kategori tidak ditemukan."
        }), 404

    data = request.get_json()

    name = data.get("name")

    if not name:
        return jsonify({
            "success": False,
            "message": "Nama kategori wajib diisi."
        }), 400

    category.name = name

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Kategori berhasil diubah.",
        "data": category.to_dict()
    }), 200

@admin_bp.route("/admin/categories/<int:id>", methods=["DELETE"])
@jwt_required()
def delete_category(id):

    category = Category.query.get(id)

    if not category:
        return jsonify({
            "success": False,
            "message": "Kategori tidak ditemukan."
        }), 404
    
    if category.products:
        return jsonify({
            "success": False,
            "message": "Kategori masih digunakan produk."
        }), 400

    db.session.delete(category)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Kategori berhasil dihapus."
    }), 200

@admin_bp.route("/admin/products", methods=["GET"])
@jwt_required()
def get_products():

    products = Product.query.all()

    data = []

    for product in products:

        data.append({

            "id": product.id,

            "category_id": product.category_id,

            "category_name": product.category.name,

            "name": product.name,

            "description": product.description,

            "price": float(product.price),

            "stock": product.stock,

            "image": product.image

        })

    return jsonify({
        "success": True,
        "data": data
    }), 200

@admin_bp.route("/admin/products", methods=["POST"])
@jwt_required()
def create_product():

    category_id = request.form.get("category_id")
    name = request.form.get("name")
    description = request.form.get("description")
    price = request.form.get("price")
    stock = request.form.get("stock")
    image = request.files.get("image")

    if (
        not category_id or
        not name or
        not description or
        not price or
        not stock or
        not image
    ):
        return jsonify({
            "success": False,
            "message": "Semua data wajib diisi."
        }), 400

    category = db.session.get(Category, int(category_id))

    if not category:
        return jsonify({
            "success": False,
            "message": "Kategori tidak ditemukan."
        }), 404

    if not allowed_file(image.filename):
        return jsonify({
            "success": False,
            "message": "Format gambar tidak didukung."
        }), 400
    
    filename = secure_filename(image.filename)

    filename = (
        f"{datetime.now().strftime('%Y%m%d%H%M%S')}_{filename}"
    )

    upload_path = os.path.join(
        current_app.config["UPLOAD_FOLDER"],
        "products"
    )

    os.makedirs(upload_path, exist_ok=True)

    image.save(
        os.path.join(upload_path, filename)
    )

    new_product = Product(
        category_id=int(category_id),
        name=name,
        description=description,
        price=float(price),
        stock=int(stock),
        image=filename
    )

    db.session.add(new_product)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Produk berhasil ditambahkan.",
        "data": new_product.to_dict()
    }), 201

@admin_bp.route("/admin/products/<int:id>", methods=["PUT"])
@jwt_required()
def update_product(id):

    product = db.session.get(Product, id)

    if not product:
        return jsonify({
            "success": False,
            "message": "Produk tidak ditemukan."
        }), 404

    category_id = request.form.get("category_id")
    name = request.form.get("name")
    description = request.form.get("description")
    price = request.form.get("price")
    stock = request.form.get("stock")
    image = request.files.get("image")

    if (
        not category_id or
        not name or
        not description or
        not price or
        not stock
    ):
        return jsonify({
            "success": False,
            "message": "Semua data wajib diisi."
        }), 400

    category = db.session.get(Category, int(category_id))

    if not category:
        return jsonify({
            "success": False,
            "message": "Kategori tidak ditemukan."
        }), 404

    if image:

        if not allowed_file(image.filename):
            return jsonify({
                "success": False,
                "message": "Format gambar tidak didukung."
            }), 400

        old_image = os.path.join(
            current_app.config["UPLOAD_FOLDER"],
            "products",
            product.image
        )

        if product.image and os.path.exists(old_image):
            os.remove(old_image)

        filename = secure_filename(image.filename)

        filename = (
            f"{datetime.now().strftime('%Y%m%d%H%M%S')}_{filename}"
        )

        upload_path = os.path.join(
            current_app.config["UPLOAD_FOLDER"],
            "products"
        )

        os.makedirs(upload_path, exist_ok=True)

        image.save(
            os.path.join(upload_path, filename)
        )

        product.image = filename

    product.category_id = int(category_id)
    product.name = name
    product.description = description
    product.price = float(price)
    product.stock = int(stock)

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Produk berhasil diperbarui.",
        "data": product.to_dict()
    }), 200

@admin_bp.route("/admin/products/<int:id>", methods=["DELETE"])
@jwt_required()
def delete_product(id):

    product = db.session.get(Product, id)

    item = OrderItem.query.filter_by(
            product_id=id
        ).first()

    if item:
            return jsonify({
                "success": False,
                "message": "Produk sudah pernah dipesan."
            }), 400

    if not product:
        return jsonify({
            "success": False,
            "message": "Produk tidak ditemukan."
        }), 404
    
    if product.image:

        image_path = os.path.join(
            current_app.config["UPLOAD_FOLDER"],
            "products",
            product.image
        )

        if os.path.exists(image_path):
            os.remove(image_path)

    db.session.delete(product)
    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Produk berhasil dihapus."
    }), 200

@admin_bp.route("/admin/orders", methods=["GET"])
@jwt_required()
def get_orders():

    orders = Order.query.order_by(Order.id.desc()).all()

    data = []

    for order in orders:

        data.append({
            "id": order.id,
            "invoice": order.invoice,
            "customer": order.user.name,
            "total": float(order.total),
            "status": order.status,
            "created_at": (
                order.created_at.strftime("%Y-%m-%d %H:%M:%S")
                if order.created_at else None
            )
        })

    return jsonify({
        "success": True,
        "data": data
    }), 200

@admin_bp.route("/admin/orders/<int:id>", methods=["GET"])
@jwt_required()
def get_order_detail(id):

    order = db.session.get(Order, id)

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
            "customer": order.user.name,
            "total": float(order.total),
            "status": order.status,
            "created_at": (
                order.created_at.strftime("%Y-%m-%d %H:%M:%S")
                if order.created_at else None
            ),
            "items": [
                {
                    "id": item.id,
                    "product_id": item.product_id,
                    "product_name": item.product.name,
                    "quantity": item.quantity,
                    "price": float(item.price),
                    "subtotal": float(item.subtotal)
                }
                for item in order.items
            ],
            "payment": (
                order.payment.to_dict()
                if order.payment else None
            )
        }
    }), 200

@admin_bp.route("/admin/orders/<int:id>/status", methods=["PUT"])
@jwt_required()
def update_order_status(id):

    order = db.session.get(Order, id)

    if not order:
        return jsonify({
            "success": False,
            "message": "Order tidak ditemukan."
        }), 404

    data = request.get_json()

    status = data.get("status")

    if not status:
        return jsonify({
            "success": False,
            "message": "Status wajib diisi."
        }), 400
    
    allowed_status = [
        "Pending",
        "Diproses",
        "Dikirim",
        "Selesai",
        "Dibatalkan"
    ]

    if status not in allowed_status:
        return jsonify({
            "success": False,
            "message": "Status tidak valid."
        }), 400
    
    order.status = status

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Status order berhasil diperbarui.",
        "data": order.to_dict()
    }), 200

@admin_bp.route("/admin/payments", methods=["GET"])
@jwt_required()
def get_payments():

    payments = Payment.query.order_by(Payment.id.desc()).all()

    data = []

    for payment in payments:

        data.append({
            "id": payment.id,
            "invoice": payment.order.invoice,
            "customer": payment.order.user.name,
            "payment_method": payment.payment_method,
            "status": payment.status,
            "payment_date": (
                payment.payment_date.strftime("%Y-%m-%d %H:%M:%S")
                if payment.payment_date else None
            )
        })

    return jsonify({
        "success": True,
        "data": data
    }), 200

@admin_bp.route("/admin/payments/<int:id>", methods=["GET"])
@jwt_required()
def get_payment_detail(id):

    payment = db.session.get(Payment, id)

    if not payment:
        return jsonify({
            "success": False,
            "message": "Pembayaran tidak ditemukan."
        }), 404

    return jsonify({
        "success": True,
        "data": {
            "id": payment.id,
            "invoice": payment.order.invoice,
            "customer": payment.order.user.name,
            "payment_method": payment.payment_method,
            "payment_date": (
                payment.payment_date.strftime("%Y-%m-%d %H:%M:%S")
                if payment.payment_date else None
            ),
            "status": payment.status,
            "proof_image": payment.proof_image,
            "order": {
                "id": payment.order.id,
                "total": float(payment.order.total),
                "status": payment.order.status
            }
        }
    }), 200

@admin_bp.route("/admin/payments/<int:id>/status", methods=["PUT"])
@jwt_required()
def update_payment_status(id):

    payment = db.session.get(Payment, id)

    if not payment:
        return jsonify({
            "success": False,
            "message": "Pembayaran tidak ditemukan."
        }), 404

    data = request.get_json()

    status = data.get("status")

    if not status:
        return jsonify({
            "success": False,
            "message": "Status wajib diisi."
        }), 400

    allowed_status = [
        "Menunggu",
        "Diterima",
        "Ditolak"
    ]

    if status not in allowed_status:
        return jsonify({
            "success": False,
            "message": "Status tidak valid."
        }), 400

    payment.status = status

    if status == "Diterima":
        payment.order.status = "Diproses"

    elif status == "Ditolak":
        payment.order.status = "Pending"

    db.session.commit()

    return jsonify({
        "success": True,
        "message": "Status pembayaran berhasil diperbarui.",
        "data": payment.to_dict()
    }), 200