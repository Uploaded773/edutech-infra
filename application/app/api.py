from flask import Flask, request, jsonify
from pathlib import Path
import psycopg
app = Flask(__name__)
def connect():
    return psycopg.connect(host="db",dbname="edutech",user="edutech",
        password=Path("/run/secrets/db_password").read_text().strip(),connect_timeout=4)
@app.get("/health")
def health():
    with connect() as conn:
        conn.execute("SELECT 1")
    return {"status":"ok"}
@app.route("/api/courses", methods=["GET", "POST"])
def courses():
    with connect() as conn:
        conn.execute("CREATE TABLE IF NOT EXISTS courses (id SERIAL PRIMARY KEY, name TEXT NOT NULL)")
        if request.method == "POST":
            name = str((request.get_json(silent=True) or {}).get("name", "")).strip()
            if not name or len(name)>120:
                return {"error":"Nom requis (120 caracteres maximum)"},400
            conn.execute("INSERT INTO courses(name) VALUES (%s)",(name,))
        rows=conn.execute("SELECT id,name FROM courses ORDER BY id").fetchall()
    return jsonify([{"id":r[0],"name":r[1]} for r in rows])
