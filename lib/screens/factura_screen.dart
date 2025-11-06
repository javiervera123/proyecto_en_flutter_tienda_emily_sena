import 'package:flutter/material.dart';

// Muestra el resumen de la factura después de una venta
class FacturaScreen extends StatelessWidget {
  final double total;

  const FacturaScreen({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Factura Generada')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.receipt_long, size: 100, color: Colors.green),
            const SizedBox(height: 20),
            Text("Pago exitoso", style: Theme.of(context).textTheme.titleLarge),
            Text("Total: \$${total.toStringAsFixed(2)}"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
              child: const Text("Volver al Catálogo"),
            ),
          ],
        ),
      ),
    );
  }
}
