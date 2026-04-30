import 'package:flutter/material.dart';

class DisenioScreen extends StatelessWidget {
  const DisenioScreen({super.key});

  static const List<Map<String, String>> _herramientas = [
    {'nombre': 'HTML5', 'desc': 'Estructura y semántica web'},
    {'nombre': 'CSS3', 'desc': 'Estilos, animaciones y responsive'},
    {'nombre': 'JavaScript', 'desc': 'Interactividad y lógica del cliente'},
    {'nombre': 'Figma', 'desc': 'Prototipado y diseño UI/UX'},
    {'nombre': 'React', 'desc': 'Librería para interfaces de usuario'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Diseño Web',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.teal.shade50,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.web, size: 64, color: Colors.teal),
                const SizedBox(height: 8),
                Text(
                  'Diseño & Desarrollo Web',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal.shade800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tecnologías frontend modernas',
                  style: TextStyle(color: Colors.teal.shade600),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _herramientas.length,
              itemBuilder: (context, index) {
                final h = _herramientas[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal.shade100,
                      child: Icon(Icons.code, color: Colors.teal),
                    ),
                    title: Text(h['nombre']!,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(h['desc']!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
