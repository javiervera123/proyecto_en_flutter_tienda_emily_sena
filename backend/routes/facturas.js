// 📁 routes/facturas.js
// Rutas para consultar o registrar facturas en MySQL

const express = require("express");
const router = express.Router();
const db = require("../db");


// 🧾 Obtener todas las facturas
router.get("/", (req, res) => {
  db.query("SELECT * FROM facturas", (err, results) => {
    if (err) {
      console.error("❌ Error al obtener facturas:", err);
      return res.status(500).json({ error: "Error al obtener facturas" });
    }
    res.json(results);
  });
});

// ➕ Crear una nueva factura
router.post("/", (req, res) => {
  const { venta_id, subtotal, impuesto, total } = req.body;

  if (!venta_id || !subtotal || !total) {
    return res.status(400).json({ error: "Faltan campos obligatorios" });
  }

  const sql =
    "INSERT INTO facturas (venta_id, subtotal, impuesto, total) VALUES (?, ?, ?, ?)";
  db.query(sql, [venta_id, subtotal, impuesto || 0, total], (err, result) => {
    if (err) {
      console.error("❌ Error al crear factura:", err);
      return res.status(500).json({ error: "Error al crear factura" });
    }
    res.status(201).json({
      message: "✅ Factura creada correctamente",
      facturaId: result.insertId,
    });
  });
});

module.exports = router;
