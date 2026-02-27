from flask import *
import os
import pymysql

app = Flask(__name__)

app.config["UPLOAD_FOLDER"] = "images"

@app.route("/api/add_appliances", methods=["POST"])
def add_appliances():
    if request.method == "POST":
        name = request.form["name"]
        brand = request.form["brand"]
        powerrating = request.form["powerrating"]
        category = request.form["category"]
        weight = request.form["weight"]
        price = request.form["price"]
        stock = request.form["stock"]
        warranty = request.form["warranty"]
        photo = request.files["photo"]

        filename = photo.filename
        photo_path = os.path.join(app.config["UPLOAD_FOLDER"], filename)
        photo.save(photo_path)

        connection = pymysql.connect(host="localhost", user="root", password="", database="online")
        cursor = connection.cursor()

        sql = "INSERT INTO appliances(name, brand, powerrating, category, weight, price, stock, warranty, photo) VALUES(%s, %s, %s, %s, %s, %s, %s, %s, %s)"

        data = (name, brand, powerrating, category, weight, price, stock, warranty, photo)

        cursor.execute(sql, data)

        connection.commit()

        return jsonify({"message" : "Appliance inserted successfully"})

@app.route("/api/add_novels", methods=["POST"])
def add_novels():
    if request.method == "POST":
        name = request.form["name"]
        author = request.form["author"]
        publisher = request.form["publisher"]
        publicationyear = request.form["publicationyear"]
        price = request.form["price"]
        stock = request.form["stock"]
        photo = request.files["photo"]

        connection = pymysql.connect(host="localhost", user="root", password="", database="online")
        cursor = connection.cursor()

        sql = "INSERT INTO novels(name, author, publisher, publicationyear, price, stock, photo) VALUE(%s, %s, %s, %s, %s, %s, %s)"
        data = (name, author, publisher, publicationyear, price, stock, photo)

        cursor.execute(sql, data)
        connection.commit()

        return jsonify({"message" : "Novel inserted successfully"})

    
app.run(debug=True)

