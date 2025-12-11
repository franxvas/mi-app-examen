import 'package:flutter/material.dart';

import '../models/lugar.dart';
import '../services/firebase_lugares_service.dart';
import '../widgets/lugar_card.dart';
import '../app_routes.dart';

class ListaLugaresScreen extends StatelessWidget {
  const ListaLugaresScreen({super.key});

  void _abrirFormulario(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.formularioLugar);
  }

  void _abrirDetalle(BuildContext context, Lugar lugar) {
    Navigator.pushNamed(
      context,
      AppRoutes.detalleLugar,
      arguments: lugar,
    );
  }

  @override
  Widget build(BuildContext context) {
    final servicio = FirebaseLugaresService.instancia;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lugares (Firestore)'),
      ),
      body: StreamBuilder<List<Lugar>>(
        stream: servicio.escucharLugares(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final lugares = snapshot.data ?? [];

          if (lugares.isEmpty) {
            return const Center(child: Text('No hay lugares registrados.'));
          }

          return ListView.builder(
            itemCount: lugares.length,
            itemBuilder: (context, index) {
              final lugar = lugares[index];
              return LugarCard(
                lugar: lugar,
                onTap: () => _abrirDetalle(context, lugar),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
