from config.db import get_db_connection


def create_user(name, email, phone, password, role):
    conn = get_db_connection()
    cursor = conn.cursor()

    query = """
    INSERT INTO users (name, email, phone, password, role)
    VALUES (%s, %s, %s, %s, %s)
    """

    cursor.execute(query, (name, email, phone, password, role))

    conn.commit()
    cursor.close()
    conn.close()
def get_user_by_email(email):
    conn = get_db_connection()
    cursor = conn.cursor()

    query = "SELECT * FROM users WHERE email = %s"
    cursor.execute(query, (email,))

    user = cursor.fetchone()

    conn.close()
    return user