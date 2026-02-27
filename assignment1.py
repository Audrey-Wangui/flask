#  create a route that is able to calculate the simple interest given the pricipal as 20000, rate as 7% and time as 8 years.

from flask import *

app = Flask(__name__)

@app.route("/ass/SI", methods = ["POST"])
def SI():
        principal = 20000
        rate = 7
        time = 8
        SI = int(principal) * int(rate) * int(time)/100
        return jsonify({"The simple interest is: ": SI})
    





    
app.run(debug=True)

