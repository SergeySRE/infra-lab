import os

import psycopg
from psycopg.rows import dict_row
from fastapi import FastAPI, HTTPException

app = FastAPI(title="Infra Lab API")


def get_db_connection():
    return psycopg.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", "5432")),
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        row_factory=dict_row,
        connect_timeout=5,
    )


@app.get("/")
def root():
    return {"message": "Infra Lab API is running"}


@app.get("/health")
def health():
    return {"status": "ok"}


@app.get("/notes")
def get_notes():
    try:
        with get_db_connection() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    "SELECT id, title, created_at FROM lab_notes ORDER BY id;"
                )
                return cur.fetchall()

    except psycopg.Error as exc:
        raise HTTPException(
            status_code=503,
            detail="Database connection failed"
        ) from exc
