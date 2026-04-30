import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, dynamic>> _cursos = [
    {
      'titulo': 'Programación Móvil',
      'subtitulo': 'Flutter, Dart y apps nativas',
      'icono': Icons.phone_android,
      'color': Colors.indigo,
      'ruta': '/programacion',
    },
    {
      'titulo': 'Diseño Web',
      'subtitulo': 'HTML, CSS, JavaScript y UI/UX',
      'icono': Icons.web,
      'color': Colors.teal,
      'ruta': '/disenio',
    },
    {
      'titulo': 'Redes y Comunicaciones',
      'subtitulo': 'TCP/IP, switches, routers',
      'icono': Icons.wifi,
      'color': Colors.orange,
      'ruta': '/redes',
    },
    {
      'titulo': 'Base de Datos',
      'subtitulo': 'SQL, NoSQL, modelado',
      'icono': Icons.storage,
      'color': Colors.purple,
      'ruta': '/programacion',
    },
    {
      'titulo': 'Ciberseguridad',
      'subtitulo': 'Ethical hacking, redes seguras',
      'icono': Icons.security,
      'color': Colors.red,
      'ruta': '/redes',
    },
    {
      'titulo': 'Inteligencia Artificial',
      'subtitulo': 'Machine learning, modelos',
      'icono': Icons.smart_toy,
      'color': Colors.green,
      'ruta': '/disenio',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Aplicación Nurena',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Cursos Disponibles',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade800,
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              itemCount: _cursos.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final curso = _cursos[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor:
                          (curso['color'] as Color).withOpacity(0.15),
                      child: Icon(
                        curso['icono'] as IconData,
                        color: curso['color'] as Color,
                      ),
                    ),
                    title: Text(
                      curso['titulo'] as String,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(curso['subtitulo'] as String),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        Navigator.pushNamed(context, curso['ruta'] as String),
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
