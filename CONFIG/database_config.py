import mysql.connector
from mysql.connector import Error

DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "YOUR_PASSWORD",
    "database": "securitisation_risk_assessment"
}


def get_connection():

    try:

        connection = mysql.connector.connect(**DB_CONFIG)

        if connection.is_connected():

            return connection

    except Error as e:

        print(e)

        raise