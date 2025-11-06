
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';


/// -------------------------------------------------------
/// 🧩 Clase ApiService
/// Maneja todas las peticiones HTTP entre Flutter y el backend.
/// Contiene métodos para:
/// - Obtener productos
/// - Agregar productos
/// - Actualizar productos
/// - Eliminar productos
/// - Crear pedidos
/// -------------------------------------------------------
class ApiService {
  /// URL base del backend (según red local)

  /// ⚠️ Si es celular físico → cambiar a IP local (ej: "http://192.168.1.10:3000")
  static const String baseUrl = "http://10.0.2.2:3000/api";// para emulador Android


  // =======================================================
  // 🟢 OBTENER TODOS LOS PRODUCTOS
  // =======================================================
  static Future<List<Producto>> obtenerProductos() async {
    final response = await http.get(Uri.parse("$baseUrl/productos"));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      // Convertimos la lista JSON en una lista de objetos Producto
      return data.map((item) => Producto.fromJson(item)).toList();
    } else {
      throw Exception("❌ Error al cargar productos: ${response.statusCode}");
    }
  }

  // =======================================================
  // 🟡 AGREGAR UN NUEVO PRODUCTO
  // =======================================================
  static Future<bool> agregarProducto(Producto producto) async {
    final response = await http.post(
      Uri.parse("$baseUrl/productos"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(producto.toJson()),
    );

    return response.statusCode == 201;
  }

  // =======================================================
  // 🔵 ACTUALIZAR UN PRODUCTO EXISTENTE
  // =======================================================
  static Future<bool> actualizarProducto(int id, Producto producto) async {
    final response = await http.put(
      Uri.parse("$baseUrl/productos/$id"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(producto.toJson()),
    );

    return response.statusCode == 200;
  }

  // =======================================================
  // 🔴 ELIMINAR UN PRODUCTO
  // =======================================================
  static Future<bool> eliminarProducto(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/productos/$id"));
    return response.statusCode == 200;
  }

  // =======================================================
  // 📦 CREAR UN NUEVO PEDIDO
  // =======================================================
  static Future<void> crearPedido(Map<String, dynamic> pedido) async {
    final url = Uri.parse("$baseUrl/pedidos");

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(pedido),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("✅ Pedido creado correctamente");
    } else {
      throw Exception("❌ Error al crear pedido: ${response.body}");
    }
  }
}
