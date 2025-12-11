import 'package:flutter/material.dart';
import '../services/api_lugares_service.dart';

class ApiLugaresScreen extends StatefulWidget {
  const ApiLugaresScreen({super.key});

  @override
  State<ApiLugaresScreen> createState() => _ApiLugaresScreenState();
}

class _ApiLugaresScreenState extends State<ApiLugaresScreen> {
  final ApiLugaresService _apiService = ApiLugaresService();
  late Future<List<ApiLugar>> _futureLugares;

  @override
  void initState() {
    super.initState();
    _futureLugares = _apiService.fetchLugaresExternos();
  }

  void _mostrarDetalle(ApiLugar item) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(item.title),
        content: Text(item.body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API Lugares Externos')),
      body: FutureBuilder<List<ApiLugar>>(
        future: _futureLugares,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final items = snapshot.data ?? [];

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${item.id}')),
                title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text(item.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                onTap: () => _mostrarDetalle(item),
              );
            },
          );
        },
      ),
    );
  }
}