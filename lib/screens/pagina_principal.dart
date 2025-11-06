import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/carrusel_productos.dart';

class PaginaPrincipal extends StatefulWidget {
  const PaginaPrincipal({super.key});

  @override
  State<PaginaPrincipal> createState() => _PaginaPrincipalState();
}

class _PaginaPrincipalState extends State<PaginaPrincipal> {
  String categoriaSeleccionada = 'Todo';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Stack(
          children: [
            // Fondo con degradado
            // Botón con degradado marrón-dorado
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF8A4E35), // marrón oscuro
                    Color(0xFFD2A679), // dorado claro
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  // Acción al presionar (ej. navegar a otra pantalla)
                },
                child: const Text(
                  'Ver productos',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),


            // Contenido principal
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // 🔍 Buscador flotante
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: const Offset(2, 3),
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar productos...',
                      prefixIcon: Icon(Icons.search, color: Colors.pinkAccent),
                      border: InputBorder.none,
                      contentPadding:
                      EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ⚡ Botones animados de categorías
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _botonAnimado('Todo', FontAwesomeIcons.boxOpen),
                      _botonAnimado('Lácteos', FontAwesomeIcons.cheese),
                      _botonAnimado('Snacks', FontAwesomeIcons.cookieBite),
                      _botonAnimado('Bebidas', FontAwesomeIcons.bottleWater),
                      _botonAnimado('Carnes', FontAwesomeIcons.drumstickBite),
                      _botonAnimado('Aseo', FontAwesomeIcons.soap),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                //  Carrusel de productos
                  CarruselProductos(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Botón redondo con animación de selección
  Widget _botonAnimado(String titulo, IconData icono) {
    final bool activo = categoriaSeleccionada == titulo;
    return GestureDetector(
      onTap: () {
        setState(() {
          categoriaSeleccionada = titulo;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: activo ? Colors.white : Colors.purple[100],
          borderRadius: BorderRadius.circular(20),
          boxShadow: activo
              ? [
            BoxShadow(
              color: Colors.purpleAccent.withOpacity(0.6),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono,
                color: activo ? Colors.pinkAccent : Colors.purple[700], size: 24),
            const SizedBox(height: 8),
            Text(
              titulo,
              style: TextStyle(
                color: activo ? Colors.pinkAccent : Colors.purple[800],
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
