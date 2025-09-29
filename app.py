import os
from flask import Flask, request, jsonify

app = Flask(__name__)
users = []

@app.route('/')
def index():
    return jsonify(message="Hello from Flask!")

@app.route('/users', methods=['GET', 'POST'])
def handle_users():
    if request.method == 'POST':
        data = request.get_json()
        if not data or "name" not in data:
            return jsonify(error="name is required"), 400
        user = {"id": len(users) + 1, "name": data["name"]}
        users.append(user)
        return jsonify(user), 201
    return jsonify(users)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)