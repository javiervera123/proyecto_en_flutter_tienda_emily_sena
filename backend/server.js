const express = require("express");
const cors = require("cors");
const bodyParser = require("body-parser");

const app = express();
const PORT = 3000;

// Middlewares
app.use(cors());
app.use(bodyParser.json());

// Rutas

app.use("/api/productos", require("./routes/productos"));
app.use("/api/pedidos", require("./routes/pedidos"));
app.use("/api/ventas", require("./routes/ventas"));
app.use("/api/facturas", require("./routes/facturas"));
app.use("/api/clientes", require("./routes/clientes"));
app.use("/api/credenciales", require("./routes/credenciales")); // para encriptar passwords
app.use("/api/usuarios", require("./routes/usuarios")); // conectar con tabla usuarios
app.use("/api/carrito", require("./routes/carrito"));


// Iniciar servidor
app.listen(PORT, () => {
  console.log(`✅ Servidor backend corriendo en http://localhost:${PORT}`);
});
