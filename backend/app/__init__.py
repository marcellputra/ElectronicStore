from flask import Flask, send_from_directory

from flask_migrate import Migrate

from app.config import Config
from app.extensions import db, jwt, cors

from app.routes.category_routes import category_bp
from app.routes.product_routes import product_bp
from app.routes.auth_routes import auth_bp
from app.routes.cart_routes import cart_bp
from app.routes.order_routes import order_bp
from app.routes.payment_routes import payment_bp
from app.routes.admin_routes import admin_bp
from app.routes.address_routes import address_bp
from app.routes.profile_routes import profile_bp

migrate = Migrate()

def create_app():
    app = Flask(__name__)

    app.config.from_object(Config)

    db.init_app(app)
    migrate.init_app(app, db)
    jwt.init_app(app)
    cors.init_app(app)

    # Register Blueprint
    app.register_blueprint(category_bp) 
    app.register_blueprint(product_bp)
    app.register_blueprint(auth_bp)
    app.register_blueprint(cart_bp)
    app.register_blueprint(order_bp)
    app.register_blueprint(payment_bp)
    app.register_blueprint(admin_bp)
    app.register_blueprint(address_bp)
    app.register_blueprint(profile_bp)

    # Test koneksi database
    with app.app_context():
        try:
            db.engine.connect()
            print("✅ Database Connected")
        except Exception as e:
            print("❌ Database Error:", e)

    @app.route("/")
    def home():
        return {
            "message": "Electronic Store API Running"
        }
    
    @app.route("/uploads/<path:filename>")
    def uploaded_file(filename):

        return send_from_directory(
            app.config["UPLOAD_FOLDER"],
            filename
        )

    return app