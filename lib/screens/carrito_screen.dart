import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../widgets/carrito_item.dart';
import '../services/api_service.dart';

class CarritoScreen extends StatefulWidget {
  final List<Producto> carrito;

  const CarritoScreen({super.key, this.carrito = const []});

  @override
  State<CarritoScreen> createState() => _CarritoScreenState();
}

class _CarritoScreenState extends State<CarritoScreen> {

  // 🧺 Lista de productos en el carrito
  List<Producto> carrito = [
    Producto(
      id_producto: 1,
      nombre_producto: "Arroz Diana 1500g",
      descripcion_producto: "Arroz blanco premium",
      precio_producto: 2500,
      stock_producto: 10,
      peso_producto: 1.5,
      tipo_medicion: '',
      codigo_barras_producto: "1234567890123",
      codigo_interno_producto: "ARZ001",
      imagen_producto: "https://cdn.shopify.com/s/files/1/0725/2310/2942/products/arroz-diana-1500g.jpg?v=1664238287",
      fecha_vto_producto: "2026-12-31",
      fecha_ingreso_producto: '',
      ultimo_movimiento_producto: '',
      estado_producto: '',
      categoria_id_producto: 1,

    ),
    Producto(
      id_producto: 2,
      nombre_producto: "Aceite Premier 1000ml",
      descripcion_producto: "Aceite vegetal refinado",
      precio_producto: 9000,
      peso_producto: 1.0,
      tipo_medicion: '',
      stock_producto: 5,
      codigo_barras_producto: "9876543210987",
      codigo_interno_producto: "ACE001",
      imagen_producto: "https://cdn.shopify.com/s/files/1/0725/2310/2942/products/aceite-premier-1000ml.jpg?v=1664238290",
      fecha_vto_producto: "2026-08-20",
      fecha_ingreso_producto: '',
      ultimo_movimiento_producto: '',
      estado_producto: '',
      categoria_id_producto: 2,

    ),
  ];

  // 🔢 Calcular total
  double get total {
    return carrito.fold(0, (sum, item) => sum + item.precio_producto);
  }

  // 🗑️ Eliminar producto
  void eliminarProducto(int index) {
    final eliminado = carrito[index];
    setState(() {
      carrito.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${eliminado.nombre_producto} eliminado del carrito')),
    );
  }

  // 💳 Confirmar compra
  void confirmarCompra() async {
    if (carrito.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('El carrito está vacío')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirmar compra"),
        content: Text("Total a pagar: \$${total.toStringAsFixed(2)}"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              try {
                // 🧾 Construir el objeto pedido
                final pedido = {
                  "cliente_id_pedido": 1, // luego puedes reemplazarlo por el cliente logueado
                  "total_pedido": total,
                  "entrega": {
                    "direccion_entrega": "Calle 123 #45-67",
                    "barrio_entrega": "Centro",
                    "coordenadas_entrega": "6.25184,-75.56359",
                    "costo_entrega": 5000,
                    "fecha_entrega": DateTime.now().toIso8601String(),
                  },
                  "productos": carrito.map((p) => {
                    "id_producto": p.id_producto,
                    "cantidad": 1,
                    "precio": p.precio_producto,
                  }).toList(),
                };

                // 📡 Enviar al backend
                await ApiService.crearPedido(pedido);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('✅ Pedido enviado correctamente'),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  ),
                );


                setState(() => carrito.clear());
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('❌ Error al enviar pedido: $e')),
                );
              }
            },
            child: const Text("Comprar"),
          ),
        ],
      ),
    );
  }

  // 🧱 UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Carrito de compras"),
        backgroundColor: Colors.green,
      ),
      body: carrito.isEmpty
          ? const Center(
        child: Text(
          "Tu carrito está vacío 🛒",
          style: TextStyle(fontSize: 18),
        ),
      )
          : Column(
        children: [
          // 📋 Lista de productos
          Expanded(
            child: ListView.builder(
              itemCount: carrito.length,
              itemBuilder: (context, index) {
                final producto = carrito[index];
                return CarritoItem(
                  producto: producto,
                  onRemove: () => eliminarProducto(index),
                );
              },
            ),
          ),

          // 🧾 Total y botón de pagar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFE8F5E9),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total: \$${total.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: confirmarCompra,
                  icon: const Icon(Icons.payment),
                  label: const Text("Pagar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
