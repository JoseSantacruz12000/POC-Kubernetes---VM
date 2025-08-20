from flask import Flask
app = Flask(__name__)

@app.route("/")
def hello():
    return "Despliegue de prueba👋"

if __name__ == "__main__":
    # host=0.0.0.0 para escuchar conexiones externas (necesario en contenedor)
    app.run(host="0.0.0.0", port=5000)
    