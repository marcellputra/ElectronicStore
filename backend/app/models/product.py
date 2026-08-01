from datetime import datetime
from flask import request

from app.extensions import db


class Product(db.Model):
    __tablename__ = "products"

    id = db.Column(db.Integer, primary_key=True)

    category_id = db.Column(
        db.Integer,
        db.ForeignKey("categories.id"),
        nullable=False,
    )

    name = db.Column(
        db.String(150),
        nullable=False,
    )

    description = db.Column(db.Text)

    price = db.Column(
        db.Numeric(12, 2),
        nullable=False,
    )

    stock = db.Column(
        db.Integer,
        default=0,
    )

    image = db.Column(
        db.String(255),
    )

    rating = db.Column(
        db.Float,
        default=5.0,
    )

    sold = db.Column(
        db.Integer,
        default=0,
    )

    is_active = db.Column(
        db.Boolean,
        default=True,
    )

    created_at = db.Column(
        db.DateTime,
        default=datetime.utcnow,
    )

    carts = db.relationship(
        "Cart",
        backref="product",
        lazy=True,
    )

    def __init__(self, **kwargs):
        super(Product, self).__init__(**kwargs)

    def to_dict(self):
        image_url = ""

        if self.image:
            image_url = (
                request.host_url.rstrip("/")
                + "/uploads/products/"
                + self.image
            )

        return {
            "id": self.id,
            "category_id": self.category_id,
            "category_name": self.category.name,
            "name": self.name,
            "description": self.description,
            "price": float(self.price),
            "stock": self.stock,
            "image": image_url,
            "rating": self.rating,
            "sold": self.sold,
            "is_active": self.is_active,
        }