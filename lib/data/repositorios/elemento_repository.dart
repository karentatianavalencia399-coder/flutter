import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:proyecto_guia_4/data/models/elemento_model.dart';

class ElementoRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collection = 'ambientesena_elemento';

  // Consultar elementos
  Future<List<ElementoModel>> getAll() async {
    final snapshot = await _firestore
        .collection(collection)
        .orderBy('Nombre')
        .get();

    return snapshot.docs
        .map((doc) => ElementoModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  // Consultar por id
  Future<ElementoModel?> getBy(String id) async {
    final doc = await _firestore.collection(collection).doc(id).get();

    if (doc.exists) {
      return ElementoModel.fromMap(doc.data()!, doc.id);
    }
    return null;
  }

  // Adicionar elemento
  Future<String> add(ElementoModel elemento) async {
    final data = {
      ...elemento.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    final ref = await _firestore.collection(collection).add(data);
    return ref.id;
  }

  // Actualizar elemento
  Future<void> update(ElementoModel elemento) async {
    final data = {
      ...elemento.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    await _firestore.collection(collection).doc(elemento.id).update(data);
  }

  // Eliminar elemento
  Future<void> delete(String id) async {
    await _firestore.collection(collection).doc(id).delete();
  }

  // Eliminar elemento con borrado de la imagen en cloudinary
}
