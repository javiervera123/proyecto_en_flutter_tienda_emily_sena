// Representa el pedido del cliente (compra virtual)
import 'producto.dart';
import 'cliente.dart';

class Pedido {
  final int id;
  final Cliente cliente;
  final List<Producto> productos;
  final String estado;
  final double total;

  Pedido({
    required this.id,
    required this.cliente,
    required this.productos,
    required this.estado,
    required this.total,
  });

  factory Pedido.fromJson(Map<String, dynamic> json) {
    return Pedido(
      id: json['id'],
      cliente: Cliente.fromJson(json['cliente']),
      productos: (json['productos'] as List)
          .map((p) => Producto.fromJson(p))
          .toList(),
      estado: json['estado'],
      total: (json['total'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cliente': cliente.toJson(),
      'productos': productos.map((p) => p.toJson()).toList(),
      'estado': estado,
      'total': total,
    };
  }
}
