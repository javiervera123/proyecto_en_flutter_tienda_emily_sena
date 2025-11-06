import 'package:flutter/material.dart';
import 'inicio_screen.dart';
import 'catalogo_screen.dart';
import 'pagina_principal.dart';
import 'package:proyecto_en_flutter_tienda_emily_sena/screens/prueba.dart';


class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _paginaActual = 0;

  // 👇 Aquí están las pantallas que aparecerán en cada pestaña
  final List<Widget> _paginas = const [
    InicioScreen(),
    CatalogoScreen(),
    PaginaPrincipal(), // podrías usar esta como “Carrito” por ahora
    PruebaColumnas(), // Perfil (la agregamos después)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _paginas[_paginaActual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _paginaActual,
        onTap: (index) {
          setState(() {
            _paginaActual = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Catálogo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Carrito',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
