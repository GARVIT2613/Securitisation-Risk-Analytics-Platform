from CONFIG.database_config import get_connection

try:

    conn = get_connection()

    print("=" * 40)
    print(" MySQL Connected Successfully ")
    print("=" * 40)

    print("Database :", conn.database)

    conn.close()

except Exception as e:

    print("Connection Failed")

    print(e)