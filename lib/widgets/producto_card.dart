import 'package:flutter/material.dart';
import '../models/producto.dart';

// -------------------------------------------------------
// Widget visual reutilizable que muestra la tarjeta de un producto.
// Contiene imagen, nombre, precio y un botón para agregar al carrito.
// -------------------------------------------------------

class ProductoCard extends StatelessWidget {
  // Recibe los datos del producto desde el modelo
  final Producto producto;

  // Callback que se ejecuta cuando se pulsa el botón "Agregar al carrito"
  final VoidCallback onAddToCart;

  const ProductoCard({
    super.key,
    required this.producto,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, // sombra para dar relieve
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Imagen del producto (desde la URL del backend)
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(
                producto.imagen,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.image_not_supported, size: 60),
              ),
            ),
          ),

          // Nombre y precio
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "\$${producto.precio.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          // Botón para agregar al carrito
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ElevatedButton(
              onPressed: onAddToCart,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Agregar al carrito"),
            ),
          ),
        ],
      ),
    );
  }
}
