// 📁 routes/carrito.js
const express = require("express");
const router = express.Router();
const db = require("../db");

// ===========================================================
// 🟢 OBTENER EL CARRITO DE UN CLIENTE (con productos incluidos)
// ===========================================================
router.get("/:cliente_id", (req, res) => {
  const { cliente_id } = req.params;

  const sql = `
    SELECT cp.id AS id_carrito_producto, p.id_producto, p.nombre_producto,
           p.precio_producto, cp.cantidad,
           (p.precio_producto * cp.cantidad) AS total
    FROM carrito c
    INNER JOIN carrito_producto cp ON c.id = cp.carrito_id
    INNER JOIN productos p ON cp.producto_id = p.id_producto
    WHERE c.cliente_id = ?;
  `;

  db.query(sql, [cliente_id], (err, results) => {
    if (err) {
      console.error("❌ Error al obtener carrito:", err);
      return res.status(500).json({ error: "Error al obtener carrito" });
    }

    res.json(results);
  });
});

// ===========================================================
// 🟡 AGREGAR PRODUCTO AL CARRITO
// ===========================================================
router.post("/", (req, res) => {
  const { cliente_id, producto_id, cantidad } = req.body;

  if (!cliente_id || !producto_id || !cantidad) {
    return res.status(400).json({ error: "Faltan datos" });
  }

  // 1️⃣ Verificar si ya existe un carrito para este cliente
  const sqlCheck = "SELECT id FROM carrito WHERE cliente_id = ? LIMIT 1";

  db.query(sqlCheck, [cliente_id], (err, rows) => {
    if (err) return res.status(500).json({ error: "Error al verificar carrito" });

    let carritoId;

    if (rows.length > 0) {
      carritoId = rows[0].id;
      insertarProducto(carritoId);
    } else {
      // 2️⃣ Crear carrito si no existe
      const sqlCrear = "INSERT INTO carrito (cliente_id, subtotal) VALUES (?, 0)";
      db.query(sqlCrear, [cliente_id], (err, result) => {
        if (err) return res.status(500).json({ error: "Error al crear carrito" });
        carritoId = result.insertId;
        insertarProducto(carritoId);
      });
    }

    // 3️⃣ Insertar producto al carrito_producto
    function insertarProducto(carritoId) {
      const sqlInsert = `
        INSERT INTO carrito_producto (carrito_id, producto_id, cantidad)
        VALUES (?, ?, ?)
        ON DUPLICATE KEY UPDATE cantidad = cantidad + VALUES(cantidad)
      `;

      db.query(sqlInsert, [carritoId, producto_id, cantidad], (err) => {
        if (err) {
          console.error("❌ Error al agregar producto:", err);
          return res.status(500).json({ error: "Error al agregar producto" });
        }

        // 4️⃣ Actualizar subtotal
        const sqlSubtotal = `
          UPDATE carrito c
          SET subtotal = (
            SELECT SUM(p.precio_producto * cp.cantidad)
            FROM carrito_producto cp
            INNER JOIN productos p ON cp.producto_id = p.id_producto
            WHERE cp.carrito_id = c.id
          )
          WHERE c.id = ?;
        `;
        db.query(sqlSubtotal, [carritoId]);
        res.status(201).json({ message: "✅ Producto agregado al carrito" });
      });
    }
  });
});

// ===========================================================
// 🔴 ELIMINAR PRODUCTO DEL CARRITO
// ===========================================================
router.delete("/:id", (req, res) => {
  const { id } = req.params;
  const sql = "DELETE FROM carrito_producto WHERE id = ?";
  db.query(sql, [id], (err, result) => {
    if (err) {
      console.error("❌ Error al eliminar producto:", err);
      return res.status(500).json({ error: "Error al eliminar producto" });
    }

    if (result.affectedRows === 0)
      return res.status(404).json({ message: "Producto no encontrado" });

    res.json({ message: "🗑️ Producto eliminado del carrito" });
  });
});

module.exports = router;
