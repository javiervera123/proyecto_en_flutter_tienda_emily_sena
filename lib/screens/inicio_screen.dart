import 'package:flutter/material.dart';
import '../widgets/carrusel_productos.dart';
import '../widgets/carrusel_ofertas.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB3E5FC), // azul claro de fondo
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------- ENCABEZADO ----------------
            Container(
              padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 10),
              color: const Color(0xFF42A5F5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/logo_emily.png', height: 50),
                      const SizedBox(width: 8),
                      const Text(
                        'Tienda Emily',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: () {},
                  )
                ],
              ),
            ),

            // ---------------- BUSCADOR ----------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar productos...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // ---------------- CARRUSEL DESCUENTOS----------------
            const CarruselOfertas(),
            const SizedBox(height: 20),

            // ---------------- CARRUSEL Productos-------
            const CarruselProductos(),
            const SizedBox(height: 20),

            // ---------------- CATEGORÍAS ----------------
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _categoria('assets/huevos.jpg', 'Huevos'),
                  _categoria('assets/mecato.jpg', 'Mecato'),
                  _categoria('assets/pescado.jpg', 'Pescados'),
                  _categoria('assets/atun.jpg', 'Enlatados'),
                  _categoria('assets/pepsi.jpg', 'Refrescos'),
                  _categoria('assets/pastas.jpg', 'Pastas'),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ---------------- PIE DE PÁGINA ----------------
            Column(
              children: const [
                Text(
                  'Realiza tus compras en',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'TIENDA EMILY',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
                Text('Y recíbelas a domicilio'),
                SizedBox(height: 10),
                Text('© 2025 Tienda Emily | Todos los derechos reservados'),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ---------- Widget de categoría ----------
  Widget _categoria(String ruta, String titulo) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          ClipOval(
            child: Image.asset(ruta, height: 60, width: 60, fit: BoxFit.cover),
          ),
          const SizedBox(height: 5),
          Text(titulo, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
