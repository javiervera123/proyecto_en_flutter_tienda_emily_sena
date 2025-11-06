// routes/pedidos.js
const express = require('express');
const router = express.Router();
const db = require('../db');

// ✅ Crear un nuevo pedido
router.post('/', async (req, res) => {
  const { cliente_id_pedido, total_pedido, productos, entrega } = req.body;

  if (!cliente_id_pedido || !productos || productos.length === 0) {
    return res.status(400).json({ error: 'Faltan datos obligatorios' });
  }

  const conn = await db.getConnection();
  try {
    await conn.beginTransaction();

    let entregaId = null;

    // 🚚 1️⃣ Si hay datos de entrega, insertamos en la tabla `entregas`
    if (entrega) {
      const [entregaResult] = await conn.execute(
        `INSERT INTO entregas (direccion_entrega, barrio_entrega, coordenadas_entrega, costo_entrega, fecha_entrega)
         VALUES (?, ?, ?, ?, CURDATE())`,
        [
          entrega.direccion_entrega || '',
          entrega.barrio_entrega || '',
          entrega.coordenadas_entrega || '',
          entrega.costo_entrega || 0,
        ]
      );
      entregaId = entregaResult.insertId;
    }

    // 🧾 2️⃣ Insertamos el pedido principal
    const [pedidoResult] = await conn.execute(
      `INSERT INTO pedidos (cliente_id_pedido, entrega_id_pedido, total_pedido, estado_pedido)
       VALUES (?, ?, ?, 'PENDIENTE')`,
      [cliente_id_pedido, entregaId, total_pedido]
    );

    const pedidoId = pedidoResult.insertId;

    // 📦 3️⃣ Insertar detalles del pedido (creamos tabla si aún no existe)
    for (const p of productos) {
      await conn.execute(
        `INSERT INTO pedido_detalle (pedido_id, producto_id, cantidad, precio_unitario)
         VALUES (?, ?, ?, ?)`,
        [
          pedidoId,
          p.id_producto || p.id_Producto, // acepta ambos formatos
          p.cantidad || 1,
          p.precio_producto || p.precio_Producto || 0,
        ]
      );
    }

    await conn.commit();

    res.status(201).json({
      mensaje: '✅ Pedido creado correctamente',
      pedido_id: pedidoId,
      entrega_id: entregaId,
    });
  } catch (error) {
    await conn.rollback();
    console.error('❌ Error al crear pedido:', error);
    res.status(500).json({ error: 'Error al crear pedido' });
  } finally {
    conn.release();
  }
});

module.exports = router;
