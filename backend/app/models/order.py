from app.extensions import db
from datetime import datetime

class Order(db.Model):
    __tablename__ = "orders"

    id = db.Column(db.Integer, primary_key=True)

    user_id = db.Column(
        db.Integer,
        db.ForeignKey("users.id"),
        nullable=False
    )

    user = db.relationship(
        "User",
        backref="orders"
    )

    invoice = db.Column(db.String(50), unique=True, nullable=False)

    recipient_name = db.Column(db.String(100))

    phone = db.Column(db.String(20))

    address = db.Column(db.Text)


    latitude = db.Column(db.Numeric(10, 8))

    longitude = db.Column(db.Numeric(11, 8))

    total = db.Column(db.Numeric(12, 2), nullable=False)

    payment_method = db.Column(db.String(50), nullable=True)

    status = db.Column(
        db.Enum(
            "Belum Bayar",
            "Menunggu Verifikasi",
            "Dikemas",
            "Dikirim",
            "Selesai",
            "Dibatalkan",
            name="order_status"
        ),
        default="Belum Bayar"
    )

    created_at = db.Column(
        db.DateTime,
        default=datetime.now
    )

    items = db.relationship(
        "OrderItem",
        backref="order",
        lazy=True
    )

    payment = db.relationship(
        "Payment",
        backref="order",
        uselist=False
    )

    def __init__(self, **kwargs):
        super(Order, self).__init__(**kwargs)

    def to_dict(self):
        return {
            "id": self.id,
            "invoice": self.invoice,
            "total": float(self.total),
            "status": self.status,
            "payment_method": self.payment_method,
            "created_at": self.created_at.strftime("%Y-%m-%d %H:%M:%S")
            if self.created_at else None
        }