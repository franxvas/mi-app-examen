import 'package:flutter/material.dart';
import '../models/lugar.dart';

class LugarCard extends StatefulWidget {
  final Lugar lugar;
  final VoidCallback? onTap;

  const LugarCard({
    super.key,
    required this.lugar,
    this.onTap,
  });

  @override
  State<LugarCard> createState() => _LugarCardState();
}

class _LugarCardState extends State<LugarCard> {
  bool esFavorito = false; // estado local, luego se puede mejorar en el examen

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              const Icon(Icons.place),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.lugar.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(widget.lugar.direccion),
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
                ),
                onPressed: () {
                  setState(() {
                    esFavorito = !esFavorito;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
