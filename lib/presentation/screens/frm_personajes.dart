//No sé por qué el color del fondo no es gris en esta screen :/
//Usé varias dos fotos dentro de la carpeta assets/images para mostrar los personajes, pero usé el Images.Network para el logo de Flutter en el drawer
import 'package:flutter/material.dart';

class FrmPersonajes extends StatelessWidget {
  const FrmPersonajes({super.key});

  @override
  Widget build(BuildContext context) {
    final characters = [
      {'name': 'Garen', 'image': 'assets/images/garen.png'},
      {'name': 'Lux', 'image': 'assets/images/lux.png'},

    ];
    
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: characters.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final c = characters[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: GridTile(
                footer: Container(
                  color: Colors.black54,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  alignment: Alignment.center,
                  child: Text(
                    c['name']!,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
                child: Image.asset(
                  c['image']!,
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}