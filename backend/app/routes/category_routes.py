from flask import Blueprint, jsonify

from app.models.category import Category

category_bp = Blueprint("category", __name__)


@category_bp.route("/categories", methods=["GET"])
def get_categories():

    categories = Category.query.order_by(Category.id.asc()).all()

    return jsonify({
        "success": True,
        "data": [
            category.to_dict()
            for category in categories
        ]
    }), 200