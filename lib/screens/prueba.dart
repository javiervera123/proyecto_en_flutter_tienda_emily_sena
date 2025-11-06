import 'package:flutter/material.dart';

class PruebaColumnas extends StatelessWidget {
  const PruebaColumnas({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amber,
      width: 280,
      height: 500,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Esto es una prueba de columnas"),
          Text("Esto es una prueba de columnas 23 flutter es muy bueno "),
        ],
      ),
    );
  }
}
