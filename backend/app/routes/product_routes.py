from flask import Blueprint, jsonify, request

from app.models.product import Product

product_bp = Blueprint("product", __name__)


@product_bp.route("/products", methods=["GET"])
def get_products():

    category_id = request.args.get("category_id", type=int)
    best_seller = request.args.get("best_seller", type=int)

    query = Product.query.filter_by(is_active=True)

    # Filter kategori
    if category_id:
        query = query.filter_by(category_id=category_id)

    # Produk terlaris
    if best_seller:
        query = query.order_by(Product.sold.desc()).limit(best_seller)
    else:
        query = query.order_by(Product.id.desc())

    products = query.all()

    return jsonify({
        "success": True,
        "data": [
            product.to_dict()
            for product in products
        ]
    }), 200

@product_bp.route("/products/<int:id>", methods=["GET"])
def get_product_detail(id):

    product = Product.query.filter_by(
        id=id,
        is_active=True
    ).first()

    if not product:
        return jsonify({
            "success": False,
            "message": "Produk tidak ditemukan."
        }), 404

    return jsonify({
        "success": True,
        "data": product.to_dict()
    }), 200

@product_bp.route("/products/search", methods=["GET"])
def search_products():

    keyword = request.args.get("q", "")

    products = Product.query.filter(
        Product.name.ilike(f"%{keyword}%"),
        Product.is_active == True
    ).order_by(Product.name.asc()).all()

    return jsonify({
        "success": True,
        "data": [
            product.to_dict()
            for product in products
        ]
    }), 200