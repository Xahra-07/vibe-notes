import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'note_actions_sheet_model.dart';
export 'note_actions_sheet_model.dart';

class NoteActionsSheetWidget extends StatefulWidget {
  const NoteActionsSheetWidget({super.key});

  @override
  State<NoteActionsSheetWidget> createState() => _NoteActionsSheetWidgetState();
}

class _NoteActionsSheetWidgetState extends State<NoteActionsSheetWidget> {
  late NoteActionsSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoteActionsSheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Close button row
            Align(
              alignment: AlignmentDirectional(1.0, 0.0),
              child: InkWell(
                onTap: () async { Navigator.pop(context); },
                child: Icon(Icons.close, color: Color(0xFF1A1A1A), size: 24.0),
              ),
            ),
            SizedBox(height: 8.0),

            // Mark as Approved
            InkWell(
              onTap: () async {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Marked as Approved'), backgroundColor: Color(0xFF1565A0)));
              },
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                child: Row(mainAxisSize: MainAxisSize.max, children: [
                  Icon(Icons.check_circle_outline, color: Color(0xFF1A1A1A), size: 24.0),
                  SizedBox(width: 16.0),
                  Text('Mark as Approved', style: FlutterFlowTheme.of(context).bodyLarge.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), fontSize: 16.0, letterSpacing: 0.0, fontWeight: FontWeight.w500)),
                ]),
              ),
            ),
            SizedBox(height: 4.0),

            // View Version History
            InkWell(
              onTap: () async {
                Navigator.pop(context);
                context.pushNamed('VersionHistory');
              },
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.history, color: Color(0xFF1A1A1A), size: 24.0),
                    SizedBox(width: 16.0),
                    Text('View Version History', style: FlutterFlowTheme.of(context).bodyLarge.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), fontSize: 16.0, letterSpacing: 0.0, fontWeight: FontWeight.w500)),
                  ]),
                  Icon(Icons.chevron_right, color: Color(0xFF9E9E9E), size: 24.0),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
