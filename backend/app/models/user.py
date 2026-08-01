from datetime import datetime

from app.extensions import db


class User(db.Model):
    __tablename__ = "users"

    id = db.Column(db.Integer,primary_key=True,)
    name = db.Column( db.String(100),nullable=False,)
    email = db.Column(db.String(100),unique=True,nullable=False,)
    # Tambahan untuk Google Sign In
    google_id = db.Column(db.String(255),unique=True,nullable=True,)
    password = db.Column(db.String(255),nullable=True,)
    phone = db.Column(db.String(20),)
    address = db.Column(db.Text,)
    photo = db.Column(db.String(255), nullable=True)
    created_at = db.Column(db.DateTime,default=datetime.now,)

    carts = db.relationship(
        "Cart",
        backref="user",
        lazy=True,
    )

    def __init__(self, **kwargs):
        super(User, self).__init__(**kwargs)

    def to_dict(self):
        return {
            "id": self.id,
            "name": self.name,
            "email": self.email,
            "google_id": self.google_id,
            "phone": self.phone,
            "address": self.address,
            "photo": self.photo,
        }