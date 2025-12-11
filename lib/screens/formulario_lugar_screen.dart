import 'package:flutter/material.dart';
import '../models/lugar.dart';
import '../services/firebase_lugares_service.dart';

class FormularioLugarScreen extends StatefulWidget {
  final Lugar? lugar; // Para edición (Actividad 4)

  const FormularioLugarScreen({super.key, this.lugar});

  @override
  State<FormularioLugarScreen> createState() => _FormularioLugarScreenState();
}

class _FormularioLugarScreenState extends State<FormularioLugarScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _descripcionCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();

  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    // Si estamos editando, llenar los campos
    if (widget.lugar != null) {
      _nombreCtrl.text = widget.lugar!.nombre;
      _descripcionCtrl.text = widget.lugar!.descripcion;
      _direccionCtrl.text = widget.lugar!.direccion;
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _descripcionCtrl.dispose();
    _direccionCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _guardando = true);

    try {
      if (widget.lugar == null) {
        // CREAR NUEVO
        final nuevoLugar = Lugar.nuevo(
          nombre: _nombreCtrl.text.trim(),
          descripcion: _descripcionCtrl.text.trim(),
          direccion: _direccionCtrl.text.trim(),
        );
        await FirebaseLugaresService.instancia.guardarLugar(nuevoLugar);
      } else {
        // EDITAR EXISTENTE (Actividad 3 y 4)
        final lugarEditado = Lugar(
          id: widget.lugar!.id,
          nombre: _nombreCtrl.text.trim(),
          descripcion: _descripcionCtrl.text.trim(),
          direccion: _direccionCtrl.text.trim(),
        );
        await FirebaseLugaresService.instancia.actualizarLugar(lugarEditado);
      }

      if (!mounted) return;
      
      // Actividad 2: SnackBar de éxito
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Operación realizada correctamente')),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final titulo = widget.lugar == null ? 'Registrar lugar' : 'Editar lugar';
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Ingrese un nombre' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descripcionCtrl,
                decoration: const InputDecoration(labelText: 'Descripción'),
                maxLines: 2,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingrese una descripción';
                  // Actividad 2: Mínimo 10 caracteres
                  if (v.length < 10) return 'Mínimo 10 caracteres';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _direccionCtrl,
                decoration: const InputDecoration(labelText: 'Dirección'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Ingrese una dirección' : null,
              ),
              const SizedBox(height: 24),
              _guardando
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _guardar,
                      child: Text(widget.lugar == null ? 'Guardar' : 'Actualizar'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}