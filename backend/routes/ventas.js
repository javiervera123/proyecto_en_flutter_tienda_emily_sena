const express = require("express");
const router = express.Router();
const db = require("../db");

// ✅ Obtener todas las ventas
router.get("/", (req, res) => {
  const sql = `
    SELECT v.id, v.fecha, c.nombre AS cliente, p.nombre AS producto, v.cantidad, v.total
    FROM ventas v
    JOIN clientes c ON v.cliente_id = c.id
    JOIN productos p ON v.producto_id = p.id
  `;
  db.query(sql, (err, results) => {
    if (err) {
      console.error("❌ Error al obtener ventas:", err);
      return res.status(500).json({ error: "Error al obtener ventas" });
    }
    res.json(results);
  });
});

// ✅ Registrar una venta
router.post("/", (req, res) => {
  const { cliente_id, producto_id, cantidad, total } = req.body;
  if (!cliente_id || !producto_id || !cantidad || !total) {
    return res.status(400).json({ error: "Faltan datos de la venta" });
  }

  const sql = `
    INSERT INTO ventas (cliente_id, producto_id, cantidad, total, fecha)
    VALUES (?, ?, ?, ?, NOW())
  `;
  db.query(sql, [cliente_id, producto_id, cantidad, total], (err, result) => {
    if (err) {
      console.error("❌ Error al registrar venta:", err);
      return res.status(500).json({ error: "Error al registrar venta" });
    }
    res.status(201).json({ message: "Venta registrada correctamente", id: result.insertId });
  });
});

// ✅ Eliminar una venta
router.delete("/:id", (req, res) => {
  const { id } = req.params;
  db.query("DELETE FROM ventas WHERE id = ?", [id], (err) => {
    if (err) {
      console.error("❌ Error al eliminar venta:", err);
      return res.status(500).json({ error: "Error al eliminar venta" });
    }
    res.json({ message: "Venta eliminada correctamente" });
  });
});

module.exports = router;
