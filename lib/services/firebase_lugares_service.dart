import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/lugar.dart';

class FirebaseLugaresService {
  FirebaseLugaresService._();
  static final FirebaseLugaresService instancia = FirebaseLugaresService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference get _lugaresCol => _db.collection('lugares');

  // CREATE
  Future<void> guardarLugar(Lugar lugar) async {
    await _lugaresCol.add(lugar.aMapa());
  }

  // READ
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

  // UPDATE - Actividad 3a
  Future<void> actualizarLugar(Lugar lugar) async {
    await _lugaresCol.doc(lugar.id).update(lugar.aMapa());
  }

  // DELETE - Actividad 3b
  Future<void> eliminarLugar(String id) async {
    await _lugaresCol.doc(id).delete();
  }
}