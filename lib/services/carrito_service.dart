import 'dart:convert';
import 'package:http/http.dart' as http;

class CarritoService {
  static const String baseUrl = "http://10.0.2.2:3000/api";

  // ✅ Obtener carrito por cliente
  static Future<List<dynamic>> obtenerCarrito(int clienteId) async {
    final response = await http.get(Uri.parse("$baseUrl/carrito/$clienteId"));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("❌ Error al obtener carrito");
    }
  }

  // ✅ Agregar producto al carrito
  static Future<bool> agregarAlCarrito(
      int clienteId, int productoId, int cantidad) async {
    final response = await http.post(
      Uri.parse("$baseUrl/carrito"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "cliente_id": clienteId,
        "producto_id": productoId,
        "cantidad": cantidad,
      }),
    );
    return response.statusCode == 201;
  }

  // ✅ Eliminar producto del carrito
  static Future<bool> eliminarDelCarrito(int idCarritoProducto) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/carrito/$idCarritoProducto"),
    );
    return response.statusCode == 200;
  }
}
