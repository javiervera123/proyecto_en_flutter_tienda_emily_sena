// 📦 models/producto.dart
// ---------------------------------------------------------
// Modelo de datos para manejar productos dentro del app.
// Refleja la estructura exacta de la tabla "productos".
// ---------------------------------------------------------

class Producto {
  // ===========================
  // 🔹 Atributos (columnas)
  // ===========================
  final int id_producto;
  final String nombre_producto;
  final String descripcion_producto;
  final double precio_producto;
  final double peso_producto;
  final String tipo_medicion; // Ej: 'UNIDAD', 'GRAMOS', 'KILOS', 'LITROS'
  final int stock_producto;
  final String codigo_barras_producto;
  final String codigo_interno_producto;
  final String imagen_producto;
  final String fecha_vto_producto;
  final String fecha_ingreso_producto;
  final String ultimo_movimiento_producto;
  final String estado_producto; // ACTIVO | INACTIVO | AGOTADO
  final int categoria_id_producto;

  // ===========================
  // 🏗️ Constructor
  // ===========================
  Producto({
    required this.id_producto,
    required this.nombre_producto,
    required this.descripcion_producto,
    required this.precio_producto,
    required this.peso_producto,
    required this.tipo_medicion,
    required this.stock_producto,
    required this.codigo_barras_producto,
    required this.codigo_interno_producto,
    required this.imagen_producto,
    required this.fecha_vto_producto,
    required this.fecha_ingreso_producto,
    required this.ultimo_movimiento_producto,
    required this.estado_producto,
    required this.categoria_id_producto,
  });

  // ===========================
  // 🧭 Getters alias (compatibilidad)
  // ===========================
  int get id => id_producto;
  String get nombre => nombre_producto;
  String get descripcion => descripcion_producto;
  double get precio => precio_producto;
  double get peso => peso_producto;
  String get medicion => tipo_medicion;
  int get stock => stock_producto;
  String get codigoBarras => codigo_barras_producto;
  String get codigoInterno => codigo_interno_producto;
  String get imagen => imagen_producto;
  String get fechaVto => fecha_vto_producto;
  String get fechaIngreso => fecha_ingreso_producto;
  String get ultimoMovimiento => ultimo_movimiento_producto;
  String get estado => estado_producto;
  int get categoriaId => categoria_id_producto;

  // ===========================
  // 🔄 Convertir desde JSON (API → Flutter)
  // ===========================
  factory Producto.fromJson(Map<String, dynamic> json) {
    print("🧩 JSON recibido desde el backend: $json"); //  para depuración
    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return Producto(
      id_producto: json['id_producto'] ?? 0,
      nombre_producto: json['nombre_producto'] ?? '',
      descripcion_producto: json['descripcion_producto'] ?? '',
      precio_producto: parseDouble(json['precio_producto']),
      peso_producto: parseDouble(json['peso_producto']),
      tipo_medicion: json['tipo_medicion'] ?? 'UNIDAD',
      stock_producto: json['stock_producto'] ?? 0,
      codigo_barras_producto: json['codigo_barras_producto'] ?? '',
      codigo_interno_producto: json['codigo_interno_producto'] ?? '',
      imagen_producto: json['imagen_producto'] ?? '',
      fecha_vto_producto: json['fecha_vto_producto'] ?? '',
      fecha_ingreso_producto: json['fecha_ingreso_producto'] ?? '',
      ultimo_movimiento_producto: json['ultimo_movimiento_producto'] ?? '',
      estado_producto: json['estado_producto'] ?? 'ACTIVO',
      categoria_id_producto: json['categoria_id_producto'] ?? 0,

    );
  }



  // ===========================
  // 🔄 Convertir a JSON (Flutter → API)
  // ===========================
  Map<String, dynamic> toJson() {
    return {
      'id_producto': id_producto,
      'nombre_producto': nombre_producto,
      'descripcion_producto': descripcion_producto,
      'precio_producto': precio_producto,
      'peso_producto': peso_producto,
      'tipo_medicion': tipo_medicion,
      'stock_producto': stock_producto,
      'codigo_barras_producto': codigo_barras_producto,
      'codigo_interno_producto': codigo_interno_producto,
      'imagen_producto': imagen_producto,
      'fecha_vto_producto': fecha_vto_producto,
      'fecha_ingreso_producto': fecha_ingreso_producto,
      'ultimo_movimiento_producto': ultimo_movimiento_producto,
      'estado_producto': estado_producto,
      'categoria_id_producto': categoria_id_producto,
    };
  }
}
