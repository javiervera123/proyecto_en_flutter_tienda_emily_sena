// Clase que representa una venta final (ya confirmada)
// Puede venir de un pedido virtual o de una venta física.

import 'producto.dart';
import 'cliente.dart';

class Venta {
  final int id;
  final Cliente cliente;
  final List<Producto> productos;
  final double total;
  final String metodoPago;
  final DateTime fecha;

  Venta({
    required this.id,
    required this.cliente,
    required this.productos,
    required this.total,
    required this.metodoPago,
    required this.fecha,
  });

  // Crea una Venta a partir de un JSON recibido del backend
  factory Venta.fromJson(Map<String, dynamic> json) {
    return Venta(
      id: json['id'],
      cliente: Cliente.fromJson(json['cliente']),
      productos: (json['productos'] as List)
          .map((p) => Producto.fromJson(p))
          .toList(),
      total: (json['total'] as num).toDouble(),
      metodoPago: json['metodoPago'],
      fecha: DateTime.parse(json['fecha']),
    );
  }

  // Convierte una Venta en JSON (para enviar al backend)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cliente': cliente.toJson(),
      'productos': productos.map((p) => p.toJson()).toList(),
      'total': total,
      'metodoPago': metodoPago,
      'fecha': fecha.toIso8601String(),
    };
  }
}
