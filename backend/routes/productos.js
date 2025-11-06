// ========================================================
//  RUTAS PARA LA TABLA "productos"

// Descripción: CRUD completo (Crear, Leer, Actualizar, Eliminar)
// ========================================================

// Importamos Express y creamos el enrutador
const express = require("express");
const router = express.Router();
// Importamos la conexión a la base de datos
const db = require("../db");

// ========================================================
// 🔹 1. OBTENER TODOS LOS PRODUCTOS
// ========================================================

router.get("/", (req, res) => {
  const sql = "SELECT * FROM productos";

  db.query(sql, (err, results) => {
    if (err) {
      console.error("❌ Error al obtener productos:", err);
      return res.status(500).json({ error: "Error del servidor" });
    }
    // Enviamos todos los productos como respuesta
    res.json(results);
  });
});

// ========================================================
//  2. AGREGAR UN NUEVO PRODUCTO
// ========================================================

router.post("/", (req, res) => {
  // Obtenemos los datos enviados desde el frontend o Postman
  const {
    nombre_producto,
    descripcion_producto,
    precio_producto,
    stock_producto,
    codigo_barras_producto,
    codigo_interno_producto,
    imagen_producto,
    fecha_vto_producto,
    categoria_id_producto,
    peso_producto,
  } = req.body;

  // Consulta SQL para insertar un nuevo producto
  const sql = `
    INSERT INTO productos
    (nombre_producto, descripcion_producto, precio_producto, stock_producto, codigo_barras_producto, codigo_interno_producto, imagen_producto, fecha_vto_producto, categoria_id_producto, peso_producto)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
  `;

  // Ejecutamos la consulta con los valores
  db.query(
    sql,
    [
      nombre_producto,
      descripcion_producto,
      precio_producto,
      stock_producto,
      codigo_barras_producto,
      codigo_interno_producto,
      imagen_producto,
      fecha_vto_producto,
      categoria_id_producto,
      peso_producto,
    ],
    (err) => {
      if (err) {
        console.error("❌ Error al insertar producto:", err.sqlMessage);
        return res.status(500).json({ error: "Error al insertar producto" });
      }

      // Si todo va bien, respondemos con éxito
      res.status(201).json({ message: "✅ Producto agregado correctamente" });
    }
  );
});

// ========================================================
//  3. ACTUALIZAR UN PRODUCTO POR ID
// ========================================================

router.put("/:id", (req, res) => {
  const { id } = req.params; // Obtenemos el ID de la URL
  const {
    nombre_producto,
    descripcion_producto,
    precio_producto,
    stock_producto,
    codigo_barras_producto,
    codigo_interno_producto,
    imagen_producto,
    fecha_vto_producto,
    categoria_id_producto,
    peso_producto,
  } = req.body;

  // Consulta SQL para actualizar el producto
  const sql = `
    UPDATE productos
    SET nombre_producto = ?,
        descripcion_producto = ?,
        precio_producto = ?,
        stock_producto = ?,
        codigo_barras_producto = ?,
        codigo_interno_producto = ?,
        imagen_producto = ?,
        fecha_vto_producto = ?,
        categoria_id_producto = ?,
        peso_producto = ?
    WHERE id_producto = ?
  `;

  // Ejecutamos la actualización
  db.query(
    sql,
    [
      nombre_producto,
      descripcion_producto,
      precio_producto,
      stock_producto,
      codigo_barras_producto,
      codigo_interno_producto,
      imagen_producto,
      fecha_vto_producto,
      categoria_id_producto,
      peso_producto,
      id,
    ],
    (err, result) => {
      if (err) {
        console.error("❌ Error al actualizar producto:", err.sqlMessage);
        return res.status(500).json({ error: "Error al actualizar producto" });
      }

      // Si no se encontró el producto
      if (result.affectedRows === 0) {
        return res.status(404).json({ error: "Producto no encontrado" });
      }

      res.json({ message: "✅ Producto actualizado correctamente" });
    }
  );
});

// ========================================================
//  4. ELIMINAR UN PRODUCTO POR ID
// ========================================================

router.delete("/:id", (req, res) => {
  const { id } = req.params; // ID del producto en la URL

  const sql = "DELETE FROM productos WHERE id_producto = ?";

  db.query(sql, [id], (err, result) => {
    if (err) {
      console.error("❌ Error al eliminar producto:", err.sqlMessage);
      return res.status(500).json({ error: "Error al eliminar producto" });
    }

    // Si no existe el producto
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: "Producto no encontrado" });
    }

    res.json({ message: " Producto eliminado correctamente" });
  });
});

// ========================================================
//  5. BUSCAR PRODUCTOS POR NOMBRE O CÓDIGO DE BARRAS
// ========================================================

router.get("/buscar/:filtro", (req, res) => {
  const { filtro } = req.params;

  const sql = `
    SELECT * FROM productos
    WHERE nombre_producto LIKE ? OR codigo_barras_producto = ?
  `;

  db.query(sql, [`%${filtro}%`, filtro], (err, results) => {
    if (err) {
      console.error("❌ Error al buscar producto:", err.sqlMessage);
      return res.status(500).json({ error: "Error al buscar producto" });
    }

    if (results.length === 0) {
      return res.status(404).json({ message: "No se encontraron productos" });
    }

    res.json(results);
  });
});

// ========================================================
// Exportamos el router para usarlo en server.js
// ========================================================
module.exports = router;
