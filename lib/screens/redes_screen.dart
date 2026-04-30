import 'package:flutter/material.dart';

class RedesScreen extends StatelessWidget {
  const RedesScreen({super.key});

  static const List<Map<String, String>> _conceptos = [
    {'concepto': 'Modelo OSI', 'desc': '7 capas del modelo de red'},
    {'concepto': 'TCP/IP', 'desc': 'Protocolo de transmisión y control'},
    {'concepto': 'Subnetting', 'desc': 'División de redes IP'},
    {'concepto': 'Switching', 'desc': 'Conmutación y VLANs'},
    {'concepto': 'Routing', 'desc': 'Protocolos OSPF, RIP, BGP'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Redes y Comunicaciones',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.orange.shade50,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.wifi, size: 64, color: Colors.orange.shade700),
                const SizedBox(height: 8),
                Text(
                  'Redes & Comunicaciones',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Infraestructura y protocolos de red',
                  style: TextStyle(color: Colors.orange.shade700),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _conceptos.length,
              itemBuilder: (context, index) {
                final c = _conceptos[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange.shade100,
                      child: Icon(Icons.lan, color: Colors.orange.shade700),
                    ),
                    title: Text(c['concepto']!,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(c['desc']!),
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
