
import os
import oracledb
from dotenv import load_dotenv

load_dotenv()

DB_USER = os.getenv("DB_USER", "YANNICK_ADMIN")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "1521")
DB_SERVICE = os.getenv("DB_SERVICE", "ORCLPDB")


def get_connection():
    if not DB_PASSWORD:
        raise ValueError("Database password is missing. Check your .env file.")

    dsn = oracledb.makedsn(
        DB_HOST,
        int(DB_PORT),
        service_name=DB_SERVICE
    )

    return oracledb.connect(
        user=DB_USER,
        password=DB_PASSWORD,
        dsn=dsn
    )

