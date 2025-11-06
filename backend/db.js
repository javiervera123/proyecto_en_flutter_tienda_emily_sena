// ========================================================
// 🗄️ CONEXIÓN A LA BASE DE DATOS (MySQL / MariaDB)
// Proyecto: Tienda Virtual SENA
// Autor: Javier Vera
// ========================================================

// Importamos el paquete mysql2 (permite conectar Node.js con MySQL o MariaDB)
const mysql = require("mysql2");

// ========================================================
// 🔧 CONFIGURACIÓN DE LA CONEXIÓN
// ========================================================
// Aquí defines los datos para acceder a tu base de datos.
// Puedes modificarlos según tu entorno (local o servidor).
const dbConfig = {
  host: "localhost",          // Servidor donde está la base de datos
  user: "root",               // Usuario de MySQL
  password: "root",           // Contraseña del usuario (aquí sí tiene)
  database: "db_tienda_online", // Nombre exacto de tu base de datos
  port: 3306                  // Puerto por defecto de MySQL (no siempre necesario)
};

// Variable donde guardaremos la conexión activa
let db;

// ========================================================
// 🔁 FUNCIÓN PARA CONECTAR Y REINTENTAR AUTOMÁTICAMENTE
// ========================================================
function conectarBD() {
  // Creamos una nueva conexión usando la configuración anterior
  db = mysql.createConnection(dbConfig);

  // Intentamos conectarnos a la base de datos
  db.connect((err) => {
    if (err) {
      // Si hay error, mostramos mensaje en consola
      console.error("❌ Error al conectar a la base de datos:", err.message);

      // Reintento automático después de 2 segundos
      console.log("🔁 Reintentando conexión en 2 segundos...");
      setTimeout(conectarBD, 2000);
    } else {
      // Si la conexión fue exitosa
      console.log("✅ Conexión exitosa a la base de datos");
    }
  });

  // ========================================================
  // ⚠️ MANEJO DE ERRORES DURANTE LA EJECUCIÓN
  // ========================================================
  // Si la conexión se pierde (por ejemplo, MySQL se reinicia),
  // se detecta el error y se intenta reconectar automáticamente.
  db.on("error", (err) => {
    console.error("⚠️ Error en la conexión MySQL:", err.code);

    // Este error ocurre cuando la conexión se cae
    if (err.code === "PROTOCOL_CONNECTION_LOST") {
      console.log("🔁 Reconectando a la base de datos...");
      conectarBD(); // reconectamos automáticamente
    } else {
      // Si es otro error, lo lanzamos para depuración
      throw err;
    }
  });
}

// Llamamos a la función por primera vez para iniciar la conexión
conectarBD();

// ========================================================
// 🚀 EXPORTAR LA CONEXIÓN
// ========================================================
// Esto permite usar `db` en cualquier otro archivo
// con: const db = require("../db");
module.exports = db;
