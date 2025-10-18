import 'package:flutter/material.dart';
import 'screens/frm_personajes.dart';
import 'screens/frm_skins.dart';
import 'screens/frm_monedas.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  //------Screens
  final List<Widget> _screens = [
    Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.home, size: 72, color: Colors.deepPurple),
          SizedBox(height: 12),
          Text('Bienvenido', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text('Selecciona una opción del menú'),
        ],
      ),
    ),
    FrmPersonajes(),
    FrmSkins(),
    FrmMonedas(),
  ];

  //------Cambiar
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context); //---cerrar el menú
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.deepPurple[600],
        title: Text('Parcial 2', style: TextStyle(color: Colors.white),)),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple[600]),
              
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png',
                    height: 80,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Menú Principal',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person, color:  Color.fromARGB(255, 236, 213, 0)),
              title: const Text('Personajes'),
              onTap: () => _onItemTapped(1),
              
            ),
            ListTile(
              leading: Icon(Icons.brush, color: const Color.fromARGB(255, 236, 213, 0),),
              title: const Text('Skins'),
              onTap: () => _onItemTapped(2),
              
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart, color: Color.fromARGB(255, 236, 213, 0)),
              title: const Text('Comprar Monedas'),
              onTap: () => _onItemTapped(3),
              
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
        backgroundColor: Colors.grey[400],
      
    );
  }
}
