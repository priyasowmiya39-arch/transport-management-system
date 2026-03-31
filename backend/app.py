from flask import Flask, render_template, redirect, session
from routes.auth_routes import auth_bp
import os
from routes.trip_routes import trip_bp



app = Flask(__name__, template_folder=os.path.join(os.path.dirname(__file__), "templates"))

app.secret_key = "secret123"

app.register_blueprint(auth_bp)
app.register_blueprint(trip_bp)

@app.route("/")
def home():
    return render_template("login.html")

@app.route("/register-page")
def register_page():
    return render_template("register.html")

@app.route("/dashboard")
def dashboard():
    if 'user_id' not in session:
        return redirect("/")
    return render_template("dashboard.html")

@app.route("/logout")
def logout():
    session.clear()
    return redirect("/")

if __name__ == "__main__":
    app.run(debug=True)


