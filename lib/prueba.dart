import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreTest {
  static Future<void> guardarDatos() async {
    await FirebaseFirestore.instance.collection('aprendices').add({
      'nombre': 'Pepito Perez',
      'fecha': DateTime.now(),
      'edad': 12,
      'documento': 65148648,
    });
  }
}
