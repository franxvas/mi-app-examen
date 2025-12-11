class Lugar {
  final String id;
  final String nombre;
  final String descripcion;
  final String direccion;

  Lugar({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.direccion,
  });

  // Para crear un nuevo lugar antes de guardar en Firestore
  Lugar.nuevo({
    required String nombre,
    required String descripcion,
    required String direccion,
  }) : this(
          id: '',
          nombre: nombre,
          descripcion: descripcion,
          direccion: direccion,
        );

  Map<String, dynamic> aMapa() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'direccion': direccion,
    };
  }

  factory Lugar.desdeDocumento(String id, Map<String, dynamic> datos) {
    return Lugar(
      id: id,
      nombre: datos['nombre'] ?? '',
      descripcion: datos['descripcion'] ?? '',
      direccion: datos['direccion'] ?? '',
    );
  }
}
