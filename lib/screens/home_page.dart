import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  // Método para cambiar de página animadamente
  void _onTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Conecta2"),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Aquí implementaremos los filtros locales más adelante
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Menú de filtros en construcción')),
              );
            },
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: [
          // Pantalla 0: Dashboard/Feed
          Container(
            color: Colors.white,
            child: const Center(child: Text("Feed: Incidencias y Ventas", style: TextStyle(fontSize: 20))),
          ),
          // Pantalla 1: Crear Publicación
          Container(
            color: Colors.grey[100],
            child: const Center(child: Text("Formulario para Crear Publicación", style: TextStyle(fontSize: 20))),
          ),
          // Pantalla 2: Perfil
          Container(
            color: Colors.white,
            child: const Center(child: Text("Perfil de Usuario", style: TextStyle(fontSize: 20))),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Comunidad"),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: "Publicar"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),
    );
  }
}