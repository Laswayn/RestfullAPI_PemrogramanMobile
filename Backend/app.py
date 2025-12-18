from flask import Flask, jsonify, request
from flask_sqlalchemy import SQLAlchemy
from flask_cors import CORS
from datetime import datetime

app = Flask(__name__)
app.config["SQLALCHEMY_DATABASE_URI"] = "sqlite:///mahasiswa.db"
app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False
db = SQLAlchemy(app)
CORS(app, resources={r"/api/*": {"origins": "*"}})

# -------------------------------- MODEL
class Mahasiswa(db.Model):
    nim       = db.Column(db.String(15), primary_key=True)
    nama      = db.Column(db.String(120), nullable=False)
    jurusan   = db.Column(db.String(60),  nullable=False)
    fakultas  = db.Column(db.String(60),  nullable=False)
    alamat    = db.Column(db.Text,        default="")
    telp      = db.Column(db.String(20),  default="")
    email     = db.Column(db.String(120), default="")
    tgl_lahir = db.Column(db.String(10),  default="")   # YYYY-MM-DD

    def to_dict(self):
        return {
            "nim": self.nim,
            "nama": self.nama,
            "jurusan": self.jurusan,
            "fakultas": self.fakultas,
            "alamat": self.alamat,
            "telp": self.telp,
            "email": self.email,
            "tgl_lahir": self.tgl_lahir
        }

# -------------------------------- BUAT TABEL
with app.app_context():
    db.create_all()

# -------------------------------- CRUD API
@app.route("/api/mahasiswa", methods=["GET"])
def get_all():
    mhs = Mahasiswa.query.all()
    return jsonify([m.to_dict() for m in mhs]), 200

@app.route("/api/mahasiswa/<nim>", methods=["GET"])
def get_one(nim):
    m = Mahasiswa.query.get(nim)
    return (jsonify(m.to_dict()), 200) if m else (jsonify({"error": "Not found"}), 404)

@app.route("/api/mahasiswa", methods=["POST"])
def add_mhs():
    data = request.json
    try:
        baru = Mahasiswa(
            nim=data["nim"],
            nama=data["nama"],
            jurusan=data["jurusan"],
            fakultas=data["fakultas"],
            alamat=data.get("alamat", ""),
            telp=data.get("telp", ""),
            email=data.get("email", ""),
            tgl_lahir=data.get("tgl_lahir", "")
        )
        db.session.add(baru)
        db.session.commit()
        return jsonify(baru.to_dict()), 201
    except Exception as e:
        db.session.rollback()
        return jsonify({"error": str(e)}), 400

@app.route("/api/mahasiswa/<nim>", methods=["PUT"])
def update_mhs(nim):
    m = Mahasiswa.query.get(nim)
    if not m: return jsonify({"error": "Not found"}), 404
    data = request.json
    try:
        m.nama      = data.get("nama", m.nama)
        m.jurusan   = data.get("jurusan", m.jurusan)
        m.fakultas  = data.get("fakultas", m.fakultas)
        m.alamat    = data.get("alamat", m.alamat)
        m.telp      = data.get("telp", m.telp)
        m.email     = data.get("email", m.email)
        m.tgl_lahir = data.get("tgl_lahir", m.tgl_lahir)
        db.session.commit()
        return jsonify(m.to_dict()), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({"error": str(e)}), 400

@app.route("/api/mahasiswa/<nim>", methods=["DELETE"])
def delete_mhs(nim):
    m = Mahasiswa.query.get(nim)
    if not m: return jsonify({"error": "Not found"}), 404
    db.session.delete(m)
    db.session.commit()
    return jsonify({"message": "Deleted"}), 200

# -------------------------------- RUN
if __name__ == "__main__":
    app.run(debug=True, host="0.0.0.0", port=5000)