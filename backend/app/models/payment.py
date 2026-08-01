from flask import request

from app.extensions import db


class Payment(db.Model):
    __tablename__ = "payments"

    id = db.Column(
        db.Integer,
        primary_key=True
    )

    order_id = db.Column(
        db.Integer,
        db.ForeignKey("orders.id"),
        nullable=False
    )

    payment_method = db.Column(
        db.String(50),
        nullable=False
    )

    proof_image = db.Column(
        db.String(255),
        nullable=True
    )

    payment_date = db.Column(
        db.DateTime
    )

    status = db.Column(
        db.Enum(
            "Menunggu",
            "Diterima",
            "Ditolak",
            name="payment_status"
        ),
        default="Menunggu"
    )

    def __init__(self, **kwargs):
        super(Payment, self).__init__(**kwargs)

    def to_dict(self):

        image_url = None

        if self.proof_image:
            image_url = (
                request.host_url.rstrip("/")
                + "/uploads/payments/"
                + self.proof_image
            )

        return {
            "id": self.id,
            "order_id": self.order_id,
            "payment_method": self.payment_method,
            "proof_image": image_url,
            "payment_date":
                self.payment_date.strftime("%Y-%m-%d %H:%M:%S")
                if self.payment_date else None,
            "status": self.status
        }