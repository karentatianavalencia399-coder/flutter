import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:proyecto_guia_4/data/models/cuentadante_model.dart';

class CuntadanteRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collection = 'ambientesena_cuentadante';

  //consultar cuentadante//
  Future<List<CuentadanteModel>> getAll() async {
    final snapshot = await _firestore.collection(collection).get();
    return snapshot.docs
        .map((doc) => CuentadanteModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  //Adicionar Cuentadante//
  Future<void> add(CuentadanteModel cuentadante) async {
    await _firestore.collection(collection).add(cuentadante.toMap());
  }

  //Actualizar Cuentadante//
  Future<void> update(CuentadanteModel cuentadante) async {
    await _firestore
        .collection(collection)
        .doc(cuentadante.id)
        .update(cuentadante.toMap());
  }

  //Eliminar Cuentadante//
  Future<void> delete(String id) async{
    await _firestore.collection(collection).doc(id).delete();
  }
}
