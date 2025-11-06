// Clase que representa la factura asociada a una venta.

import 'venta.dart';

class Factura {
  final int id;
  final Venta venta;
  final double subtotal;
  final double impuesto;
  final double total;

  Factura({
    required this.id,
    required this.venta,
    required this.subtotal,
    required this.impuesto,
    required this.total,
  });

  // Recibir desde backend
  factory Factura.fromJson(Map<String, dynamic> json) {
    return Factura(
      id: json['id'],
      venta: Venta.fromJson(json['venta']),
      subtotal: (json['subtotal'] as num).toDouble(),
      impuesto: (json['impuesto'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
    );
  }

  // Enviar al backend
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'venta': venta.toJson(),
      'subtotal': subtotal,
      'impuesto': impuesto,
      'total': total,
    };
  }
}
