import 'package:equatable/equatable.dart';

class ElementoModel extends Equatable {
  final String id;
  final String nombre;
  final String tipo;
  final String observacion;
  final String? foto;
  final String ambienteId;
  final String? publicId;

  const ElementoModel({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.observacion,
    this.foto,
    required this.ambienteId,
    this.publicId,
  });

  ElementoModel copyWith({
    String? id,
    String? nombre,
    String? tipo,
    String? observacion,
    String? foto,
    String? ambienteId,
    String? publicId,
  }) {
    return ElementoModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      observacion: observacion ?? this.observacion,
      foto: foto ?? this.foto,
      ambienteId: ambienteId ?? this.ambienteId,
      publicId: publicId ?? this.publicId,
    );
  }

  factory ElementoModel.fromMap(Map<String, dynamic> map, String id) {
    return ElementoModel(
      id: id,
      nombre: map['Nombre'] ?? '',
      tipo: map['Tipo'] ?? '',
      observacion: map['Observacion'] ?? '',
      foto: map['Foto'],
      ambienteId: map['AmbienteId'] ?? '',
      publicId: map['Public_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'Nombre': nombre,
      'Tipo': tipo,
      'Observacion': observacion,
      'Foto': foto,
      'AmbienteId': ambienteId,
      'Public_id': publicId,
    };
  }

  @override
  List<Object?> get props => [
    id,
    nombre,
    tipo,
    observacion,
    foto,
    ambienteId,
    publicId,
  ];
}
