import 'package:flutter/material.dart';
import '../models/lugar.dart';

class LugarCard extends StatefulWidget {
  final Lugar lugar;
  final VoidCallback? onTap;
  final bool isGridView; // Nuevo parámetro para saber si estamos en cuadrícula

  const LugarCard({
    super.key,
    required this.lugar,
    this.onTap,
    this.isGridView = false, // Por defecto es lista (falso)
  });

  @override
  State<LugarCard> createState() => _LugarCardState();
}

class _LugarCardState extends State<LugarCard> {
  bool esFavorito = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, // Para que el InkWell respete los bordes redondeados
      child: InkWell(
        onTap: widget.onTap,
        child: widget.isGridView ? _buildGridContent() : _buildListContent(),
      ),
    );
  }

  // DISEÑO PARA LISTA (El que tenías antes, ideal para ListView)
  Widget _buildListContent() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          const Icon(Icons.place, size: 40, color: Colors.deepPurple),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.lugar.nombre,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(widget.lugar.direccion, style: TextStyle(color: Colors.grey[600])),
                Text(
                  widget.lugar.descripcion,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              esFavorito ? Icons.favorite : Icons.favorite_border,
              color: esFavorito ? Colors.red : null,
            ),
            onPressed: () => setState(() => esFavorito = !esFavorito),
          ),
        ],
      ),
    );
  }

  // DISEÑO PARA CUADRÍCULA (Corrección para imagen)
Widget _buildGridContent() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icono o imagen superior
        Container(
          width: double.infinity,
          height: 80, // tamaño fijo
          color: Colors.deepPurple.shade50,
          child: const Icon(Icons.place, size: 48, color: Colors.deepPurple),
        ),
        const SizedBox(height: 8),
        // Nombre y botón favorito
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                widget.lugar.nombre,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            InkWell(
              onTap: () => setState(() => esFavorito = !esFavorito),
              child: Icon(
                esFavorito ? Icons.favorite : Icons.favorite_border,
                size: 20,
                color: esFavorito ? Colors.red : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        // Dirección
        Text(
          widget.lugar.direccion,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        // Descripción
        Text(
          widget.lugar.descripcion,
          style: const TextStyle(fontSize: 13),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}
}