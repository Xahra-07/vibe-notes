import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'version_history_model.dart';
export 'version_history_model.dart';

class VersionHistoryWidget extends StatefulWidget {
  const VersionHistoryWidget({super.key});

  static String routeName = 'VersionHistory';
  static String routePath = '/versionHistory';

  @override
  State<VersionHistoryWidget> createState() => _VersionHistoryWidgetState();
}

class _VersionHistoryWidgetState extends State<VersionHistoryWidget> {
  late VersionHistoryModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, String>> _versions = [
    {'name': 'Current Version', 'time': '10:22pm, Sep 1'},
    {'name': 'Version 3', 'time': '02:12am, Aug 31'},
    {'name': 'Version 2', 'time': '05:12pm, Aug 28'},
    {'name': 'Version 1', 'time': '12:12pm, Aug 26'},
  ];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VersionHistoryModel());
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
        backgroundColor: Colors.white,
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 20.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                InkWell(
                  onTap: () async { context.safePop(); },
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 20.0),
                    SizedBox(width: 8.0),
                    Text('Back', style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), letterSpacing: 0.0, fontWeight: FontWeight.w500)),
                  ]),
                ),
                SizedBox(height: 24.0),

                // Version list
                Expanded(
                  child: ListView.separated(
                    itemCount: _versions.length,
                    separatorBuilder: (context, index) {
                      if (index == 0) {
                        // Dotted divider after current version
                        return Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 16.0),
                          child: CustomPaint(size: Size(double.infinity, 1.0), painter: _DottedLinePainter(color: Color(0xFFE0E0E0))),
                        );
                      }
                      return SizedBox(height: 24.0);
                    },
                    itemBuilder: (context, index) {
                      final v = _versions[index];
                      return InkWell(
                        onTap: () async {
                          // Navigate to note detail for this version
                          context.pushNamed('NoteDetail');
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            // Clock icon
                            Container(
                              width: 40.0, height: 40.0,
                              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Color(0xFF1565A0), width: 1.5)),
                              child: Icon(Icons.access_time, color: Color(0xFF1565A0), size: 20.0),
                            ),
                            SizedBox(width: 16.0),
                            Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                              Text(v['name']!, style: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), fontSize: 15.0, letterSpacing: 0.0, fontWeight: FontWeight.w600)),
                              SizedBox(height: 2.0),
                              Text(v['time']!, style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xFF9E9E9E), fontSize: 13.0, letterSpacing: 0.0)),
                            ]),
                          ],
                        ),
                      );
                    },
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

class _DottedLinePainter extends CustomPainter {
  final Color color;
  _DottedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeWidth = 1.0..style = PaintingStyle.stroke;
    double dashWidth = 4.0, dashSpace = 3.0, startX = 0.0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
