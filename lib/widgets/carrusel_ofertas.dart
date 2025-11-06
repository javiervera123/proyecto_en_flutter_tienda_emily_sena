import 'package:flutter/material.dart';
import "package:carousel_slider/carousel_slider.dart";


class CarruselOfertas extends StatefulWidget {
  const CarruselOfertas({super.key});

  @override
  State<CarruselOfertas> createState() => _CarruselOfertasState();
}

class _CarruselOfertasState extends State<CarruselOfertas>
    with SingleTickerProviderStateMixin {
  int _current = 0;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<Map<String, String>> ofertas = [
    {
      'imagen': 'assets/oferta1.webp',
      'texto': 'Descuentos en frutas frescas'
    },
    {
      'imagen': 'assets/descuento_10.jpg',
      'texto': ' 2x1 en productos lácteos'
    },
    {
      'imagen': 'assets/fotopromo.jpg',
      'texto': 'Carnes seleccionadas al mejor precio'
    },
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPageChanged(int index, _) {
    setState(() {
      _current = index;
    });
    _controller.forward(from: 0);
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: ofertas.length,
          itemBuilder: (context, index, realIndex) {
            final oferta = ofertas[index];
            return Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // Imagen del carrusel
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    oferta['imagen']!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),

                // Capa semitransparente
                Container(
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(15),
                    ),
                  ),
                ),

                // Texto animado
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        oferta['texto']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(2, 2),
                              blurRadius: 4,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
          options: CarouselOptions(
            height: 200,
            autoPlay: true,
            enlargeCenterPage: true,
            autoPlayInterval: const Duration(seconds: 3),
            onPageChanged: _onPageChanged,

          ),
        ),

        // Indicadores inferiores
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: ofertas.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () => _onPageChanged(entry.key, CarouselPageChangedReason.manual),
              child: Container(
                width: 10.0,
                height: 10.0,
                margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _current == entry.key
                      ? Colors.blueAccent
                      : Colors.grey.withOpacity(0.4),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
