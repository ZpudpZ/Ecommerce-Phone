from flask import Flask, render_template, request, redirect, url_for, session
from flask_mysqldb import MySQL
import joblib
import numpy as np

app = Flask(__name__)

# 🔑 Clave secreta para manejar sesiones
app.secret_key = 'clave_secreta_super_segura'

# ⚙️ Configuración de conexión con MariaDB (XAMPP)
app.config['MYSQL_HOST'] = 'localhost'
app.config['MYSQL_USER'] = 'root'
app.config['MYSQL_PASSWORD'] = 'admin'
app.config['MYSQL_DB'] = 'tienda_celulares'
app.config['MYSQL_CURSORCLASS'] = 'DictCursor'

mysql = MySQL(app)

# 🏠 Página principal (lista de productos)
@app.route('/')
def index():
    cur = mysql.connection.cursor()
    cur.execute("SELECT * FROM productos")
    productos = cur.fetchall()
    return render_template('index.html', productos=productos)

# 👨‍💼 Página de administración
@app.route('/admin')
def admin():
    cur = mysql.connection.cursor()
    cur.execute("SELECT * FROM productos")
    productos = cur.fetchall()
    return render_template('admin.html', productos=productos)

# ➕ Agregar nuevo producto
@app.route('/producto/nuevo', methods=['POST'])
def agregar_producto():
    marca = request.form['marca']
    modelo = request.form['modelo']
    precio = request.form['precio']
    caracteristicas = request.form['caracteristicas']
    imagen = request.form['imagen']

    cur = mysql.connection.cursor()
    cur.execute("""
        INSERT INTO productos (marca, modelo, precio, caracteristicas, imagen)
        VALUES (%s, %s, %s, %s, %s)
    """, (marca, modelo, precio, caracteristicas, imagen))
    mysql.connection.commit()
    return redirect(url_for('admin'))

# ❌ Eliminar producto
@app.route('/producto/eliminar/<int:id>')
def eliminar_producto(id):
    cur = mysql.connection.cursor()
    cur.execute("DELETE FROM productos WHERE id = %s", (id,))
    mysql.connection.commit()
    return redirect(url_for('admin'))

# 🛒 Mostrar carrito
@app.route('/carrito')
def carrito():
    carrito = session.get('carrito', [])
    total = sum(item['precio'] for item in carrito)
    return render_template('carrito.html', carrito=carrito, total=total)

# 🛍️ Agregar producto al carrito
@app.route('/agregar_carrito/<int:id>')
def agregar_carrito(id):
    cur = mysql.connection.cursor()
    cur.execute("SELECT * FROM productos WHERE id = %s", (id,))
    producto = cur.fetchone()

    if producto:
        carrito = session.get('carrito', [])
        carrito.append(producto)
        session['carrito'] = carrito

    return redirect(url_for('index'))

# 🗑️ Vaciar carrito
@app.route('/vaciar_carrito')
def vaciar_carrito():
    session.pop('carrito', None)
    return redirect(url_for('carrito'))

# 🤖 Página para predecir si un celular se venderá o no
@app.route('/predecir', methods=['GET', 'POST'])
def predecir():
    if request.method == 'POST':
        try:
            # Cargar modelo entrenado
            modelo = joblib.load('modelo_ventas.pkl')

            # Obtener valores del formulario
            battery_power = float(request.form['battery_power'])
            ram = float(request.form['ram'])
            int_memory = float(request.form['int_memory'])
            pc = float(request.form['pc'])
            px_height = float(request.form['px_height'])
            px_width = float(request.form['px_width'])

            # Crear arreglo con los datos ingresados
            entrada = np.array([[battery_power, ram, int_memory, pc, px_height, px_width]])

            # Hacer predicción
            prediccion = modelo.predict(entrada)[0]

            # Interpretar resultado
            mensaje = "✅ Alta probabilidad de venta" if prediccion == 1 else "⚠️ Baja probabilidad de venta"

            return render_template('prediccion.html', mensaje=mensaje)
        except Exception as e:
            return render_template('prediccion.html', mensaje=f"Error: {str(e)}")

    return render_template('prediccion.html')

if __name__ == '__main__':
    app.run(debug=True)
