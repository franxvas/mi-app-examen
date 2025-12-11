import 'package:flutter/material.dart';
import '../models/lugar.dart';

class DetalleLugarScreen extends StatelessWidget {
  final Lugar? lugar;

  const DetalleLugarScreen({super.key, this.lugar});

  @override
  Widget build(BuildContext context) {
    if (lugar == null) {
      return const Scaffold(
        body: Center(child: Text('No se encontró el lugar')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(lugar!.nombre),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lugar!.descripcion,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            Text('Dirección: ${lugar!.direccion}'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Aquí en el examen: AlertDialog + eliminar / editar
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Acción de ejemplo sobre el lugar.'),
                  ),
                );
              },
              child: const Text('Acción de ejemplo'),
            ),
          ],
        ),
      ),
    );
  }
}
