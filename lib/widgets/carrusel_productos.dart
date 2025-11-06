import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CarruselProductos extends StatefulWidget {
  const CarruselProductos({super.key});

  @override
  State<CarruselProductos> createState() => _CarruselProductosState();
}

class _CarruselProductosState extends State<CarruselProductos> {
  int _current = 0;

  final List<Map<String, String>> productos = [
    {'imagen': 'assets/huevos.jpg', 'nombre': 'Huevos AA'},
    {'imagen': 'assets/pescado.jpg', 'nombre': 'Pescado fresco'},
    {'imagen': 'assets/mecato.jpg', 'nombre': 'Mecato variado'},
    {'imagen': 'assets/pepsi.jpg', 'nombre': 'Pepsi 1.5L'},
    {'imagen': 'assets/pastas.jpg', 'nombre': 'Pasta La Muñeca'},
    {'imagen': 'assets/atun.jpg', 'nombre': 'Atún Van Camps'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          '🛒 Productos destacados',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.pink,
          ),
        ),
        const SizedBox(height: 10),

        CarouselSlider.builder(
          itemCount: productos.length,
          itemBuilder: (context, index, realIndex) {
            final producto = productos[index];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(15)),
                      child: Image.asset(
                        producto['imagen']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      producto['nombre']!,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),

                  // 🔘 BOTONES DE ACCIÓN
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  '${producto['nombre']} agregado al carrito 🛒'),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                        child: const Text('Agregar'),
                      ),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.pink,
                          side: const BorderSide(color: Colors.pink),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(producto['nombre']!),
                              content: Image.asset(producto['imagen']!),
                            ),
                          );
                        },
                        child: const Text('Ver más'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
          options: CarouselOptions(
            height: 260,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.7,
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
        ),
      ],
    );
  }
}
