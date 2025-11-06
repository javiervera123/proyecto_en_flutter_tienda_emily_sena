// widgets/carrito_item.dart
import 'package:flutter/material.dart';
import '../models/producto.dart';

class CarritoItem extends StatelessWidget {
  final Producto producto;
  final VoidCallback onRemove;

  const CarritoItem({
    super.key,
    required this.producto,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Image.network(
          producto.imagen_producto,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(producto.nombre_producto),
        subtitle: Text("\$${producto.precio_producto.toStringAsFixed(2)}"),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onRemove,
        ),
      ),
    );
  }
}
