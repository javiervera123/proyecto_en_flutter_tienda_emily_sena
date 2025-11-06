const express = require("express");
const router = express.Router();
const db = require("../db");

// ==============================
// 🔹 OBTENER TODOS LOS USUARIOS
// ==============================
router.get("/", (req, res) => {
  const sql = "SELECT * FROM usuarios";
  db.query(sql, (err, results) => {
    if (err) {
      console.error("❌ Error al obtener usuarios:", err);
      return res.status(500).json({ error: "Error al obtener usuarios" });
    }
    res.json(results);
  });
});

// ==============================
// 🔹 OBTENER USUARIO POR ID
// ==============================
router.get("/:id", (req, res) => {
  const { id } = req.params;
  const sql = "SELECT * FROM usuarios WHERE id_usuario = ?";
  db.query(sql, [id], (err, results) => {
    if (err) {
      console.error("❌ Error al obtener usuario:", err);
      return res.status(500).json({ error: "Error al obtener usuario" });
    }
    if (results.length === 0) {
      return res.status(404).json({ error: "Usuario no encontrado" });
    }
    res.json(results[0]);
  });
});

// ==============================
// 🔹 REGISTRAR UN NUEVO USUARIO
// ==============================
router.post("/", (req, res) => {
  const {
    nombre_usuario,
    apellido1_usuario,
    apellido2_usuario,
    direccion_usuario,
    celular_usuario,
    correo_usuario,
    tipo__usuario,
    estado
  } = req.body;

  const sql = `
    INSERT INTO usuarios
    (nombre_usuario, apellido1_usuario, apellido2_usuario, direccion_usuario, celular_usuario, correo_usuario, tipo__usuario, estado)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?)
  `;

  db.query(
    sql,
    [nombre_usuario, apellido1_usuario, apellido2_usuario, direccion_usuario, celular_usuario, correo_usuario, tipo__usuario || "INVITADO", estado || "ACTIVO"],
    (err, result) => {
      if (err) {
        console.error("❌ Error al registrar usuario:", err);
        return res.status(500).json({ error: "Error al registrar usuario" });
      }
      res.status(201).json({
        message: "✅ Usuario registrado correctamente",
        id_usuario: result.insertId
      });
    }
  );
});

// ==============================
// 🔹 ACTUALIZAR DATOS DE UN USUARIO
// ==============================
router.put("/:id", (req, res) => {
  const { id } = req.params;
  const {
    nombre_usuario,
    apellido1_usuario,
    apellido2_usuario,
    direccion_usuario,
    celular_usuario,
    correo_usuario,
    tipo__usuario,
    estado
  } = req.body;

  const sql = `
    UPDATE usuarios SET
      nombre_usuario = ?,
      apellido1_usuario = ?,
      apellido2_usuario = ?,
      direccion_usuario = ?,
      celular_usuario = ?,
      correo_usuario = ?,
      tipo__usuario = ?,
      estado = ?
    WHERE id_usuario = ?
  `;

  db.query(
    sql,
    [nombre_usuario, apellido1_usuario, apellido2_usuario, direccion_usuario, celular_usuario, correo_usuario, tipo__usuario, estado, id],
    (err, result) => {
      if (err) {
        console.error("❌ Error al actualizar usuario:", err);
        return res.status(500).json({ error: "Error al actualizar usuario" });
      }
      if (result.affectedRows === 0) {
        return res.status(404).json({ error: "Usuario no encontrado" });
      }
      res.json({ message: "✅ Usuario actualizado correctamente" });
    }
  );
});

// ==============================
// 🔹 ELIMINAR USUARIO
// ==============================
router.delete("/:id", (req, res) => {
  const { id } = req.params;
  const sql = "DELETE FROM usuarios WHERE id_usuario = ?";
  db.query(sql, [id], (err, result) => {
    if (err) {
      console.error("❌ Error al eliminar usuario:", err);
      return res.status(500).json({ error: "Error al eliminar usuario" });
    }
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: "Usuario no encontrado" });
    }
    res.json({ message: "🗑️ Usuario eliminado correctamente" });
  });
});

module.exports = router;
