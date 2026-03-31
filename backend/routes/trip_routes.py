from flask import Blueprint
from controllers.trip_controller import recommend_mode

# ✅ CREATE BLUEPRINT
trip_bp = Blueprint('trip_bp', __name__)

# ✅ DEFINE ROUTE
@trip_bp.route("/recommend", methods=["POST"])
def recommend():
    return recommend_mode()