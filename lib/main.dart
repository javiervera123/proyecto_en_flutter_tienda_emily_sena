// ---------------------------------------------------------
// Tienda Virtual Emily
// Proyecto Flutter  con pantalla de inicio + carrusel
// ---------------------------------------------------------
import 'dart:async';

import 'package:proyecto_en_flutter_tienda_emily_sena/screens/carrito_screen.dart';
import 'package:proyecto_en_flutter_tienda_emily_sena/screens/menu_screen.dart';
import 'package:proyecto_en_flutter_tienda_emily_sena/screens/pagina_principal.dart';
import 'package:proyecto_en_flutter_tienda_emily_sena/screens/productos_screen.dart';
import 'package:proyecto_en_flutter_tienda_emily_sena/widgets/carrusel_productos.dart';
import 'package:proyecto_en_flutter_tienda_emily_sena/screens/catalogo_screen.dart';
import 'screens/prueba.dart';
import 'package:flutter/material.dart';
import 'package:proyecto_en_flutter_tienda_emily_sena/theme/app_theme.dart';

void main() {

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tienda Virtual Emily',
      theme: AppTheme.temaEmily,
      home:  ProductosScreen(),//MenuScreen(), // inicia con el menú

    );
  }
}

// ---------------------------------------------------------
// Pantalla de inicio con 2  carruseles
// ---------------------------------------------------------
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // SafeArea evita que el contenido se meta bajo la barra de estado
        child: SingleChildScrollView(
          // Permite desplazarse si el contenido es más alto que la pantalla
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              // Centra los widgets vertical y horizontalmente
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),

                // ---------------- LOGO ----------------
                Center(
                  child: Image.asset(
                    'assets/logo_emily.png',
                    height: 160,
                  ),
                ),

                const SizedBox(height: 40),

                // ---------------- TÍTULO ----------------
                const Text(
                  'Bienvenido a Tienda Virtual Emily',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                // ---------------- SUBTÍTULO ----------------
                const Text(
                  'Compra tus productos favoritos y recíbelos a domicilio',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                // ---------------- CARRUSEL DE OFERTAS ----------------
                const CarruselWidget(), // Carrusel animado creado abajo

                const SizedBox(height: 50),
                CarruselProductos(),

                // ---------------- BOTÓN PRINCIPAL ----------------
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CatalogoScreen()),
                    );
                  },

                  child: const Text(
                    'Ver productos',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),

                // ===========0codigo de prueba
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PruebaColumnas()),
                    );
                  },
                  child: const Text(
                    'Ir a prueba de columnas',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),




                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//  Widget del carrusel de ofertas animado con indicadores
// ---------------------------------------------------------
class CarruselWidget extends StatefulWidget {
  const CarruselWidget({super.key});

  @override
  State<CarruselWidget> createState() => _CarruselWidgetState();
}

class _CarruselWidgetState extends State<CarruselWidget> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  // Lista de banners con imagen y texto
  final List<Map<String, String>> _banners = [
    {
      'imagen': 'assets/descuento_10.jpg',
      'texto': '¡Descuento del 10% en productos seleccionados! '
    },
    {
      'imagen': 'assets/oferta1.webp',
      'texto': 'Productos lácteos con descuento '
    },
    {
      'imagen': 'assets/comprar_en_linea.webp',
      'texto': 'Compra y recibe a domicilio '
    },
  ];

  @override
  void initState() {
    super.initState();
    // Cambia automáticamente de página cada 3 segundos
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_controller.hasClients) {
        setState(() {
          _currentPage = (_currentPage + 1) % _banners.length;
        });
        _controller.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Carrusel principal
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _controller,
            itemCount: _banners.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              final banner = _banners[index];
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Imagen de fondo
                    Image.asset(
                      banner['imagen']!,
                      fit: BoxFit.cover,
                    ),
                    // Degradado oscuro para el texto
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.5),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    // Texto encima de la imagen
                    Positioned(
                      bottom: 16,
                      left: 16,
                      right: 16,
                      child: Text(
                        banner['texto']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              color: Colors.black45,
                              offset: Offset(1, 1),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        // Indicadores de página (puntos)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
                (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentPage == index ? 12 : 8,
              height: _currentPage == index ? 12 : 8,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? Colors.pink
                    : Colors.pink.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
