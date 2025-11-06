// 📱 productos_screen.dart
// ---------------------------------------------------------
// Muestra todos los productos obtenidos del backend.
// Usa ApiService.obtenerProductos() y el modelo Producto.
// ---------------------------------------------------------

import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/api_service.dart';
import 'detalle_producto_screen.dart';

class ProductosScreen extends StatefulWidget {
  const ProductosScreen({super.key});

  @override
  State<ProductosScreen> createState() => _ProductosScreenState();
}

class _ProductosScreenState extends State<ProductosScreen> {
  late Future<List<Producto>> _productosFuture;

  @override
  void initState() {
    super.initState();
    // 🔹 Al iniciar, cargamos los productos desde el backend
    _productosFuture = ApiService.obtenerProductos();
  }

  // ======================================================
  //  Widget principal
  // ======================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🛒 Catálogo de Productos"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: FutureBuilder<List<Producto>>(
        future: _productosFuture,
        builder: (context, snapshot) {
          // 🕑 Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          //  Si hubo error
          if (snapshot.hasError) {
            return Center(
              child: Text(
                "❌ Error al cargar productos: ${snapshot.error}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          //  Si no hay productos
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No hay productos disponibles"),
            );
          }

          // ✅ Si hay productos, los mostramos
          final productos = snapshot.data!;

          return ListView.builder(
            itemCount: productos.length,
            itemBuilder: (context, i) {
              final p = productos[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: (p.imagen_producto.isNotEmpty)
                      ? Image.network(
                    p.imagen_producto,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported),
                  )
                      : const Icon(Icons.shopping_bag, size: 40, color: Colors.teal),

                  title: Text(
                    p.nombre_producto,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "Precio: \$${p.precio_producto.toStringAsFixed(2)}\nStock: ${p.stock_producto}",
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetalleProductoScreen(producto: p),
                        ),
                      );
                    },

                ),
              );
            },
          );
        },
      ),
    );
  }
}
