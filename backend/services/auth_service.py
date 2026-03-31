from models.user_model import create_user
from models.user_model import get_user_by_email

def login_service(data):
    email = data['email']
    password = data['password']

    user = get_user_by_email(email)

    if user and user[3] == password:
        return user

    return None

def register_service(data):
    existing_user = get_user_by_email(data['email'])

    if existing_user:
        return "User already exists"

    create_user(
        data['name'],
        data['email'],
        data['phone'],
        data['password'],
        data['role']
    )

    return "User Registered Successfully"
