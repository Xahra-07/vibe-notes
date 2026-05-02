import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'notes_home_model.dart';
export 'notes_home_model.dart';

class NotesHomeWidget extends StatefulWidget {
  const NotesHomeWidget({super.key});

  static String routeName = 'NotesHome';
  static String routePath = '/notesHome';

  @override
  State<NotesHomeWidget> createState() => _NotesHomeWidgetState();
}

class _NotesHomeWidgetState extends State<NotesHomeWidget> {
  late NotesHomeModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotesHomeModel());
    _model.searchFieldTextController ??= TextEditingController();
    _model.searchFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { FocusScope.of(context).unfocus(); },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFF1A1A1A),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row: Notes title + avatar
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Notes', style: FlutterFlowTheme.of(context).headlineMedium.override(fontFamily: 'Outfit', color: Colors.white, fontSize: 28.0, letterSpacing: 0.0, fontWeight: FontWeight.bold)),
                    Container(
                      width: 44.0, height: 44.0,
                      decoration: BoxDecoration(color: Color(0xFF3A3A3A), shape: BoxShape.circle, border: Border.all(color: Color(0xFF555555), width: 1.5)),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(22.0),
                        child: Image.network('https://ui-avatars.com/api/?name=Akinola&background=1565A0&color=fff&size=88', fit: BoxFit.cover),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.0),
                // Search bar
                TextFormField(
                  controller: _model.searchFieldTextController,
                  focusNode: _model.searchFieldFocusNode,
                  decoration: InputDecoration(
                    hintText: 'Search notes...',
                    hintStyle: FlutterFlowTheme.of(context).labelMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF9E9E9E), letterSpacing: 0.0),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF9E9E9E), size: 24.0),
                    filled: true,
                    fillColor: Color(0xFF2E2E2E),
                    enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent, width: 0.0), borderRadius: BorderRadius.circular(12.0)),
                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFF1565A0), width: 1.5), borderRadius: BorderRadius.circular(12.0)),
                    contentPadding: EdgeInsetsDirectional.fromSTEB(16.0, 14.0, 16.0, 14.0),
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Colors.white, letterSpacing: 0.0),
                ),
                SizedBox(height: 40.0),
                // Empty state
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.note_alt_outlined, color: Color(0xFF555555), size: 64.0),
                        SizedBox(height: 16.0),
                        Text('No notes yet', style: FlutterFlowTheme.of(context).bodyLarge.override(fontFamily: 'Readex Pro', color: Color(0xFF757575), fontSize: 16.0, letterSpacing: 0.0)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
