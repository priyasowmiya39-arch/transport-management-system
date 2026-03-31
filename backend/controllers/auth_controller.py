from flask import request
from services.auth_service import register_service
from services.auth_service import login_service
from flask import redirect
from flask import session


def register_user():
    data = request.form

    register_service(data)

    return redirect("/dashboard")

def login_user():
    data = request.form

    user = login_service(data)

    if user:
        session['user_id'] = user[0]
        session['user_name'] = user[1]
        return redirect("/dashboard")
    else:
        return "Invalid Email or Password"
