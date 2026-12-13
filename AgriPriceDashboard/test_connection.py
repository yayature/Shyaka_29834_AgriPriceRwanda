
from config import get_connection

try:
    connection = get_connection()
    cursor = connection.cursor()

    cursor.execute("""
        SELECT
            USER,
            SYS_CONTEXT('USERENV', 'SERVICE_NAME')
        FROM dual
    """)

    result = cursor.fetchone()

    print("Oracle connection successful!")
    print("Database user:", result[0])
    print("Database service:", result[1])

    cursor.close()
    connection.close()

except Exception as error:
    print("Connection failed:", error)
