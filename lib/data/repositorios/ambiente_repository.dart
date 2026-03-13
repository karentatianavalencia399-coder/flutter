import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:proyecto_guia_4/data/models/ambiente_model.dart';

class AmbienteRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collection = 'ambientesena_ambiente';

  //consultar ambiente//

  Future<List<AmbienteModel>> getAll() async{
    final snapshot = await _firestore.collection(collection).get();
    return snapshot.docs
    .map((doc) => AmbienteModel.fromMap(doc.data(), doc.id))
    .toList();
  }

  //Adicionar ambiente//

  Future<void> add(AmbienteModel ambiente) async {
    await _firestore.collection(collection).add(ambiente.toMap());
  }

  //Actualizar Ambiente//
  Future<void> update(AmbienteModel ambiente) async{
    await _firestore
      .collection(collection)
      .doc(ambiente.id)
      .update(ambiente
      .toMap());
  }

  //Eliminar Ambiente//
  Future<void> delete(String id) async{
    await _firestore.collection(collection).doc(id).delete();
  }
}
  
  