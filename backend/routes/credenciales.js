const express = require("express");
const router = express.Router();
const db = require("../db");
const bcrypt = require("bcryptjs"); // para encriptar contraseñas



// ==============================
// 🔹 OBTENER TODAS LAS CREDENCIALES
// ==============================
router.get("/", (req, res) => {
  const sql = "SELECT * FROM credenciales";
  db.query(sql, (err, results) => {
    if (err) {
      console.error("❌ Error al obtener credenciales:", err);
      return res.status(500).json({ error: "Error al obtener credenciales" });
    }
    res.json(results);
  });
});

// ==============================
// 🔹 AGREGAR UNA NUEVA CREDENCIAL
// ==============================
router.post("/", async (req, res) => {
  const { usuario_id_credenciales, username_credenciales, password_credenciales } = req.body;

  if (!usuario_id_credenciales || !username_credenciales || !password_credenciales) {
    return res.status(400).json({ error: "Todos los campos son obligatorios" });
  }

  try {
    // Encriptar la contraseña antes de guardarla
    const hashedPassword = await bcrypt.hash(password_credenciales, 10);

    const sql = `
      INSERT INTO credenciales (usuario_id_credenciales, username_credenciales, password_credenciales)
      VALUES (?, ?, ?)
    `;
    db.query(sql, [usuario_id_credenciales, username_credenciales, hashedPassword], (err) => {
      if (err) {
        console.error("❌ Error al insertar credencial:", err);
        return res.status(500).json({ error: "Error al registrar credencial" });
      }
      res.status(201).json({ message: "✅ Credencial creada correctamente" });
    });
  } catch (error) {
    console.error("❌ Error al encriptar contraseña:", error);
    res.status(500).json({ error: "Error en el servidor" });
  }
});

// ==============================
// 🔹 LOGIN DE USUARIO (VALIDAR CREDENCIALES)
// ==============================
router.post("/login", (req, res) => {
  const { username_credenciales, password_credenciales } = req.body;

  const sql = "SELECT * FROM credenciales WHERE username_credenciales = ?";
  db.query(sql, [username_credenciales], async (err, results) => {
    if (err) {
      console.error("❌ Error al buscar usuario:", err);
      return res.status(500).json({ error: "Error en el servidor" });
    }

    if (results.length === 0) {
      return res.status(404).json({ error: "Usuario no encontrado" });
    }

    const credencial = results[0];

    // Comparar la contraseña encriptada
    const passwordValida = await bcrypt.compare(password_credenciales, credencial.password_credenciales);
    if (!passwordValida) {
      return res.status(401).json({ error: "Contraseña incorrecta" });
    }

    res.json({
      message: "✅ Login exitoso",
      usuario: {
        id_credenciales: credencial.id_credenciales,
        username: credencial.username_credenciales,
      },
    });
  });
});

module.exports = router;
