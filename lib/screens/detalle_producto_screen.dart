//  detalle_producto_screen.dart
// ---------------------------------------------------------
// Muestra los detalles completos de un producto seleccionado
// desde la lista principal (ProductosScreen).
// ---------------------------------------------------------

import 'package:flutter/material.dart';
import '../models/producto.dart';

class DetalleProductoScreen extends StatelessWidget {
  final Producto producto;

  const DetalleProductoScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(producto.nombre_producto),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Imagen del producto
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: producto.imagen_producto.isNotEmpty
                    ? Image.network(
                  producto.imagen_producto,
                  width: 250,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 120),
                )
                    : const Icon(Icons.shopping_bag, size: 120, color: Colors.teal),
              ),
            ),
            const SizedBox(height: 20),

            // 🧾 Nombre y precio
            Text(
              producto.nombre_producto,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "\$${producto.precio_producto.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 20, color: Colors.green),
            ),
            const SizedBox(height: 20),

            // 🧱 Descripción
            const Text(
              "Descripción:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              producto.descripcion_producto.isNotEmpty
                  ? producto.descripcion_producto
                  : "Sin descripción disponible.",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // 📦 Datos adicionales
            const Text(
              "Detalles del producto:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _infoRow("Código de barras:", producto.codigo_barras_producto),
            _infoRow("Código interno:", producto.codigo_interno_producto),
            _infoRow("Stock disponible:", producto.stock_producto.toString()),
            _infoRow("Peso:", "${producto.peso_producto} Kg"),
            _infoRow("Tipo de medición:", producto.tipo_medicion),
            _infoRow("Estado:", producto.estado_producto),
            _infoRow("Fecha ingreso:", producto.fecha_ingreso_producto),
            _infoRow("Último movimiento:", producto.ultimo_movimiento_producto),
            _infoRow("Fecha de vencimiento:", producto.fecha_vto_producto),

            const SizedBox(height: 30),

            // 🛒 Botón para agregar al carrito
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${producto.nombre_producto} agregado al carrito 🛒"),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text("Agregar al carrito"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Widget auxiliar para mostrar filas de información
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
