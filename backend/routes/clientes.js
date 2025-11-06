const express = require("express");
const router = express.Router();
const db = require("../db");

// ✅ Obtener todos los clientes
router.get("/", (req, res) => {
  db.query("SELECT * FROM clientes", (err, results) => {
    if (err) {
      console.error("❌ Error al obtener clientes:", err);
      return res.status(500).json({ error: "Error al obtener clientes" });
    }
    res.json(results);
  });
});

// ✅ Agregar un nuevo cliente
router.post("/", (req, res) => {
  const { nombre, telefono, correo } = req.body;
  if (!nombre || !telefono || !correo) {
    return res.status(400).json({ error: "Faltan datos del cliente" });
  }

  const sql = "INSERT INTO clientes (nombre, telefono, correo) VALUES (?, ?, ?)";
  db.query(sql, [nombre, telefono, correo], (err, result) => {
    if (err) {
      console.error("❌ Error al insertar cliente:", err);
      return res.status(500).json({ error: "Error al registrar cliente" });
    }
    res.status(201).json({ message: "Cliente registrado correctamente", id: result.insertId });
  });
});

// ✅ Actualizar cliente
router.put("/:id", (req, res) => {
  const { id } = req.params;
  const { nombre, telefono, correo } = req.body;
  const sql = "UPDATE clientes SET nombre=?, telefono=?, correo=? WHERE id=?";
  db.query(sql, [nombre, telefono, correo, id], (err) => {
    if (err) {
      console.error("❌ Error al actualizar cliente:", err);
      return res.status(500).json({ error: "Error al actualizar cliente" });
    }
    res.json({ message: "Cliente actualizado correctamente" });
  });
});

// ✅ Eliminar cliente
router.delete("/:id", (req, res) => {
  const { id } = req.params;
  db.query("DELETE FROM clientes WHERE id=?", [id], (err) => {
    if (err) {
      console.error("❌ Error al eliminar cliente:", err);
      return res.status(500).json({ error: "Error al eliminar cliente" });
    }
    res.json({ message: "Cliente eliminado correctamente" });
  });
});

module.exports = router;
