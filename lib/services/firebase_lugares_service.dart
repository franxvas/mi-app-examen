import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/lugar.dart';

class FirebaseLugaresService {
  FirebaseLugaresService._();
  static final FirebaseLugaresService instancia = FirebaseLugaresService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference get _lugaresCol => _db.collection('lugares');

  // CREATE – ya implementado
  Future<void> guardarLugar(Lugar lugar) async {
    await _lugaresCol.add(lugar.aMapa());
  }

  // READ – lista en tiempo real
  Stream<List<Lugar>> escucharLugares() {
    return _lugaresCol.snapshots().map(
      (snapshot) {
        return snapshot.docs
            .map(
              (doc) => Lugar.desdeDocumento(
                doc.id,
                doc.data() as Map<String, dynamic>,
              ),
            )
            .toList();
      },
    );
  }

  // UPDATE – para el examen (lo implementan los estudiantes)
  Future<void> actualizarLugar(Lugar lugar) async {
    // TODO: Implementar en el examen (editar lugar)
    throw UnimplementedError();
  }

  // DELETE – para el examen (lo implementan los estudiantes)
  Future<void> eliminarLugar(String id) async {
    // TODO: Implementar en el examen (eliminar lugar)
    throw UnimplementedError();
  }
}
