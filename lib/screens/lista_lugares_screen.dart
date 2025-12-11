import 'package:flutter/material.dart';
import '../models/lugar.dart';
import '../services/firebase_lugares_service.dart';
import '../widgets/lugar_card.dart';
import '../app_routes.dart';

class ListaLugaresScreen extends StatefulWidget {
  const ListaLugaresScreen({super.key});

  @override
  State<ListaLugaresScreen> createState() => _ListaLugaresScreenState();
}

class _ListaLugaresScreenState extends State<ListaLugaresScreen> {
  String _filtro = "";
  bool _isGridView = false; // Actividad 5
  bool _ordenAscendente = true;

  void _abrirFormulario() {
    Navigator.pushNamed(context, AppRoutes.formularioLugar);
  }

  void _abrirDetalle(Lugar lugar) {
    Navigator.pushNamed(
      context,
      AppRoutes.detalleLugar,
      arguments: lugar,
    );
  }

  // Actividad 6: BottomSheet
  void _mostrarOpcionesOrden() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.arrow_upward),
              title: const Text('Ordenar A-Z'),
              onTap: () {
                setState(() => _ordenAscendente = true);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.arrow_downward),
              title: const Text('Ordenar Z-A'),
              onTap: () {
                setState(() => _ordenAscendente = false);
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final servicio = FirebaseLugaresService.instancia;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lugares'),
        // Actividad 5: SearchBar en AppBar
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Filtrar por nombre...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (val) {
                setState(() => _filtro = val);
              },
            ),
          ),
        ),
        actions: [
          // Actividad 5: Botón toggle vista
          IconButton(
            icon: Icon(_isGridView ? Icons.view_list : Icons.grid_view),
            onPressed: () {
              setState(() => _isGridView = !_isGridView);
            },
          ),
          // Actividad 6: Botón BottomSheet
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: _mostrarOpcionesOrden,
          )
        ],
      ),
      body: StreamBuilder<List<Lugar>>(
        stream: servicio.escucharLugares(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          var lugares = snapshot.data ?? [];

          // Filtrado local
          if (_filtro.isNotEmpty) {
            lugares = lugares
                .where((l) =>
                    l.nombre.toLowerCase().contains(_filtro.toLowerCase()))
                .toList();
          }

          // Ordenamiento local
          lugares.sort((a, b) => _ordenAscendente
              ? a.nombre.compareTo(b.nombre)
              : b.nombre.compareTo(a.nombre));

          if (lugares.isEmpty) {
            return const Center(child: Text('No hay lugares.'));
          }

          // Renderizado condicional Lista vs Grilla
          if (_isGridView) {
            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: lugares.length,
              itemBuilder: (context, index) {
                // Reutilizamos LugarCard simplificado o tal cual
                final lugar = lugares[index];
                return LugarCard(lugar: lugar, onTap: () => _abrirDetalle(lugar));
              },
            );
          } else {
            return ListView.builder(
              itemCount: lugares.length,
              itemBuilder: (context, index) {
                final lugar = lugares[index];
                return LugarCard(
                  lugar: lugar,
                  onTap: () => _abrirDetalle(lugar),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        child: const Icon(Icons.add),
      ),
    );
  }
}