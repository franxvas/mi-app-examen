import 'package:flutter/material.dart';
import '../models/lugar.dart';
import '../services/firebase_lugares_service.dart';
import '../app_routes.dart';

class DetalleLugarScreen extends StatelessWidget {
  final Lugar? lugar;

  const DetalleLugarScreen({super.key, this.lugar});

  void _eliminar(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar'),
        content: const Text('¿Deseas eliminar este lugar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx); // cerrar dialogo
              await FirebaseLugaresService.instancia.eliminarLugar(lugar!.id);
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Lugar eliminado correctamente')),
              );
              Navigator.pop(context); // volver a la lista
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _editar(BuildContext context) {
    // Actividad 4: Navegar al formulario enviando el lugar
    Navigator.pushNamed(
      context,
      AppRoutes.formularioLugar,
      arguments: lugar,
    );
  }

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
            Text('Dirección: ${lugar!.direccion}', style: const TextStyle(fontStyle: FontStyle.italic)),
            const SizedBox(height: 24),
            // Actividad 3: Botones Editar y Eliminar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _editar(context),
                  icon: const Icon(Icons.edit),
                  label: const Text('Editar'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _eliminar(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    foregroundColor: Colors.red,
                  ),
                  icon: const Icon(Icons.delete),
                  label: const Text('Eliminar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}