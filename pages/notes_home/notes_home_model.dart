import '/flutter_flow/flutter_flow_util.dart';
import 'notes_home_widget.dart' show NotesHomeWidget;
import 'package:flutter/material.dart';

class NotesHomeModel extends FlutterFlowModel<NotesHomeWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for searchField widget.
  FocusNode? searchFieldFocusNode;
  TextEditingController? searchFieldTextController;
  String? Function(BuildContext, String?)? searchFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFieldFocusNode?.dispose();
    searchFieldTextController?.dispose();
  }
}
