# 3Dedos — Tienda online

Tienda online para **3Dedos**, una PyME que diseña y fabrica productos
impresos en 3D inspirados en videojuegos y cultura geek.

Proyecto hecho con **Python (Flask) + SQLite** en el backend y **HTML, CSS y
JavaScript** (sin frameworks) en el frontend. Incluye un **algoritmo de
recomendación propio** escrito en Python.

---

## ¿Qué incluye?

- **Tienda** (`/`): catálogo con búsqueda y filtros (tipo, saga, videojuego,
  consola, precio), ficha de producto con recomendados, "más vendidos",
  carrito con **mínimo de 3 llaveros**, compra como **invitado**, eventos,
  contacto (WhatsApp/Instagram), newsletter y preguntas frecuentes.
- **Panel de administración** (`/admin`): login, gestión de productos, stock,
  precios, estados de pedidos, eventos, descuentos y enlaces de contacto.
- **Algoritmo de recomendación** en Python (`backend/recomendador.py`).

---

## Cómo ejecutarlo (paso a paso)

> Necesitas **Python 3.10 o superior** instalado.

1. Abre una terminal dentro de la carpeta `backend`:

   ```bash
   cd backend
   ```

2. (Opcional pero recomendado) Crea un entorno virtual:

   ```bash
   python -m venv venv
   venv\Scripts\activate        # Windows
   # source venv/bin/activate   # Mac / Linux
   ```

3. Instala las dependencias:

   ```bash
   pip install -r requirements.txt
   ```

4. Crea la base de datos (solo la primera vez):

   ```bash
   python crear_db.py
   ```

5. Levanta el servidor:

   ```bash
   python app.py
   ```

6. Abre el navegador en: **http://localhost:5000**
   - Tienda: `http://localhost:5000/`
   - Panel admin: `http://localhost:5000/admin`

---

## Usuarios de prueba

| Rol    | Correo                          | Contraseña   |
|--------|---------------------------------|--------------|
| Admin  | `diegodelgadounquen@gmail.com`  | `admin123`   |
| Cliente| `cliente-a@example.com`         | `cliente123` |

> Cambia estas contraseñas antes de usar el proyecto de verdad.

---

## Estructura del proyecto

```
3dedos/
├── backend/
│   ├── app.py            # Servidor Flask + API REST
│   ├── db.py             # Conexión a la base de datos
│   ├── recomendador.py   # Algoritmo de recomendación (Python)
│   ├── crear_db.py       # Crea y carga la base de datos
│   ├── schema.sql        # Estructura de las tablas
│   ├── requirements.txt  # Dependencias de Python
│   └── datos/
│       └── 3dedos.sqlite3  # Base de datos (se genera con crear_db.py)
├── frontend/
│   ├── index.html        # Tienda
│   ├── admin.html        # Panel de administración
│   ├── css/
│   │   ├── estilos.css   # Estilos de la tienda
│   │   └── admin.css     # Estilos del panel
│   └── js/
│       ├── api.js        # Funciones compartidas (fetch, formato)
│       ├── tienda.js     # Lógica de la tienda
│       ├── carrito.js    # Lógica del carrito
│       └── admin.js      # Lógica del panel
├── docs/
│   ├── GUIA.md           # Explicación detallada de cómo funciona todo
│   ├── XAMPP.md          # Cómo conectarlo a XAMPP (MySQL)
│   └── CORREOS.md        # Cómo activar el envío de correos (Brevo)
└── README.md             # Este archivo
```

---

## Documentación

- **`docs/GUIA.md`** — explica cómo funciona cada parte y por qué se hizo así.
- **`docs/XAMPP.md`** — cómo pasar la base de datos a MySQL con XAMPP.
- **`docs/CORREOS.md`** — cómo activar el envío real de correos con Brevo (la tienda funciona igual sin configurarlo: "modo simulado").
