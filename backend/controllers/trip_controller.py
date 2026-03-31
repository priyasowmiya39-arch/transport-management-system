from flask import request, jsonify
from services.transport_service import recommend_transport

def recommend_mode():
    data = request.json
    distance = data['distance']

    mode = recommend_transport(distance)

    return jsonify({"mode": mode})