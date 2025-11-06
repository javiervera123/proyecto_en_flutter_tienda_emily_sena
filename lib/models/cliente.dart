// Representa al cliente de la tienda (usuario común que compra productos)
class Cliente {
  final int id;
  final String nombre;
  final String correo;
  final String direccion;

  Cliente({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.direccion,
  });

  factory Cliente.fromJson(Map<String, dynamic> json) {
    return Cliente(
      id: json['id'],
      nombre: json['nombre'],
      correo: json['correo'],
      direccion: json['direccion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'correo': correo,
      'direccion': direccion,
    };
  }
}
