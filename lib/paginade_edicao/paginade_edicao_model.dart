import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'paginade_edicao_widget.dart' show PaginadeEdicaoWidget;
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class PaginadeEdicaoModel extends FlutterFlowModel<PaginadeEdicaoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nome widget.
  FocusNode? nomeFocusNode;
  TextEditingController? nomeTextController;
  String? Function(BuildContext, String?)? nomeTextControllerValidator;
  String? _nomeTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Novo nome is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // State field(s) for idade widget.
  FocusNode? idadeFocusNode;
  TextEditingController? idadeTextController;
  String? Function(BuildContext, String?)? idadeTextControllerValidator;
  String? _idadeTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nova idade is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // State field(s) for curso widget.
  FocusNode? cursoFocusNode;
  TextEditingController? cursoTextController;
  String? Function(BuildContext, String?)? cursoTextControllerValidator;
  String? _cursoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Novo curso is required';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (PutEstudantes)] action in Button widget.
  ApiCallResponse? apiResultsfx;
  AudioPlayer? soundPlayer;

  @override
  void initState(BuildContext context) {
    nomeTextControllerValidator = _nomeTextControllerValidator;
    idadeTextControllerValidator = _idadeTextControllerValidator;
    cursoTextControllerValidator = _cursoTextControllerValidator;
  }

  @override
  void dispose() {
    nomeFocusNode?.dispose();
    nomeTextController?.dispose();

    idadeFocusNode?.dispose();
    idadeTextController?.dispose();

    cursoFocusNode?.dispose();
    cursoTextController?.dispose();
  }
}
