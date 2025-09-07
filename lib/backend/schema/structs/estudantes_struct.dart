// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EstudantesStruct extends BaseStruct {
  EstudantesStruct({
    String? id,
    String? nome,
    String? idade,
    String? curso,
  })  : _id = id,
        _nome = nome,
        _idade = idade,
        _curso = curso;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "idade" field.
  String? _idade;
  String get idade => _idade ?? '';
  set idade(String? val) => _idade = val;

  bool hasIdade() => _idade != null;

  // "curso" field.
  String? _curso;
  String get curso => _curso ?? '';
  set curso(String? val) => _curso = val;

  bool hasCurso() => _curso != null;

  static EstudantesStruct fromMap(Map<String, dynamic> data) =>
      EstudantesStruct(
        id: data['id'] as String?,
        nome: data['nome'] as String?,
        idade: data['idade'] as String?,
        curso: data['curso'] as String?,
      );

  static EstudantesStruct? maybeFromMap(dynamic data) => data is Map
      ? EstudantesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'nome': _nome,
        'idade': _idade,
        'curso': _curso,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'idade': serializeParam(
          _idade,
          ParamType.String,
        ),
        'curso': serializeParam(
          _curso,
          ParamType.String,
        ),
      }.withoutNulls;

  static EstudantesStruct fromSerializableMap(Map<String, dynamic> data) =>
      EstudantesStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        idade: deserializeParam(
          data['idade'],
          ParamType.String,
          false,
        ),
        curso: deserializeParam(
          data['curso'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'EstudantesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EstudantesStruct &&
        id == other.id &&
        nome == other.nome &&
        idade == other.idade &&
        curso == other.curso;
  }

  @override
  int get hashCode => const ListEquality().hash([id, nome, idade, curso]);
}

EstudantesStruct createEstudantesStruct({
  String? id,
  String? nome,
  String? idade,
  String? curso,
}) =>
    EstudantesStruct(
      id: id,
      nome: nome,
      idade: idade,
      curso: curso,
    );
