import 'package:flutter/material.dart';

class ProgramacionScreen extends StatelessWidget {
  const ProgramacionScreen({super.key});

  static const List<Map<String, String>> _temas = [
    {'tema': 'Introducción a Dart', 'desc': 'Variables, tipos y funciones'},
    {'tema': 'Widgets en Flutter', 'desc': 'Stateless y Stateful widgets'},
    {'tema': 'Navegación', 'desc': 'Routes y Navigator'},
    {'tema': 'Gestión de estado', 'desc': 'setState, Provider, Riverpod'},
    {'tema': 'Consumo de APIs', 'desc': 'HTTP, JSON y dio'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Programación Móvil',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.indigo.shade50,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.phone_android, size: 64, color: Colors.indigo),
                const SizedBox(height: 8),
                Text(
                  'Flutter & Dart',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Desarrollo de apps multiplataforma',
                  style: TextStyle(color: Colors.indigo.shade600),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _temas.length,
              itemBuilder: (context, index) {
                final t = _temas[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo.shade100,
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: Colors.indigo,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(t['tema']!,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(t['desc']!),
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
