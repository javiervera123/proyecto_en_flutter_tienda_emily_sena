// 📦 pedido_screen.dart
// Pantalla para confirmar el pedido (paso después del carrito)

import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/api_service.dart';

class PedidoScreen extends StatefulWidget {
  final List<Producto> carrito;

  const PedidoScreen({super.key, required this.carrito});

  @override
  State<PedidoScreen> createState() => _PedidoScreenState();
}

class _PedidoScreenState extends State<PedidoScreen> {
  final ApiService api = ApiService();

  bool enviando = false;
  String mensaje = "";

  double get total => widget.carrito.fold(0, (sum, item) => sum + item.precio);

  Future<void> confirmarPedido() async {
    setState(() {
      enviando = true;
      mensaje = "";
    });

    try {
      // Aquí simulamos el envío del pedido al backend
      final pedido = {
        "cliente_id": 1, // ⚠️ Luego lo cambias por el ID real del cliente logueado
        "productos": widget.carrito.map((p) => p.toJson()).toList(),
        "total": total,
      };

      await ApiService.crearPedido(pedido); // 👉 llama la API para guardar el pedido

      setState(() {
        mensaje = "✅ Pedido enviado correctamente.";
        enviando = false;
      });
    } catch (e) {
      setState(() {
        mensaje = "❌ Error al enviar pedido: $e";
        enviando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Confirmar Pedido")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Resumen de tu pedido:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Lista de productos
            Expanded(
              child: ListView.builder(
                itemCount: widget.carrito.length,
                itemBuilder: (context, i) {
                  final producto = widget.carrito[i];
                  return ListTile(
                    leading: Image.network(
                      producto.imagen,
                      width: 50,
                      errorBuilder: (_, __, ___) => const Icon(Icons.image),
                    ),
                    title: Text(producto.nombre),
                    trailing: Text("\$${producto.precio.toStringAsFixed(2)}"),
                  );
                },
              ),
            ),

            // Total
            Text(
              "Total: \$${total.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Botón de confirmar pedido
            ElevatedButton.icon(
              icon: enviando
                  ? const SizedBox(
                  width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.check_circle_outline),
              onPressed: enviando ? null : confirmarPedido,
              label: const Text("Confirmar Pedido"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 16),
            if (mensaje.isNotEmpty)
              Text(
                mensaje,
                style: TextStyle(
                  color: mensaje.startsWith("✅") ? Colors.green : Colors.red,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
