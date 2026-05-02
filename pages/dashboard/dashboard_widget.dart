import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dashboard_model.dart';
export 'dashboard_model.dart';

class DashboardWidget extends StatefulWidget {
  const DashboardWidget({super.key});

  static String routeName = 'Dashboard';
  static String routePath = '/dashboard';

  @override
  State<DashboardWidget> createState() => _DashboardWidgetState();
}

class _DashboardWidgetState extends State<DashboardWidget> {
  late DashboardModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DashboardModel());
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
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 20.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting card row
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      // Avatar + greeting chip
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(color: Color(0xFF1565A0), borderRadius: BorderRadius.circular(30.0)),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(4.0, 4.0, 20.0, 4.0),
                            child: Row(mainAxisSize: MainAxisSize.min, children: [
                              Container(
                                width: 52.0, height: 52.0,
                                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2.0)),
                                child: ClipRRect(borderRadius: BorderRadius.circular(26.0), child: Image.network('https://ui-avatars.com/api/?name=Akinola&background=0D4A73&color=fff&size=104', fit: BoxFit.cover)),
                              ),
                              SizedBox(width: 12.0),
                              Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                Text('Hi, Good Day', style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xCCFFFFFF), fontSize: 12.0, letterSpacing: 0.0)),
                                Text('Akinola', style: FlutterFlowTheme.of(context).titleMedium.override(fontFamily: 'Outfit', color: Colors.white, fontSize: 18.0, letterSpacing: 0.0, fontWeight: FontWeight.w600)),
                              ]),
                            ]),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.0),
                      // Search icon
                      Container(
                        width: 44.0, height: 44.0,
                        decoration: BoxDecoration(color: Color(0xFFF0F0F0), shape: BoxShape.circle),
                        child: Icon(Icons.search, color: Color(0xFF1A1A1A), size: 22.0),
                      ),
                      SizedBox(width: 8.0),
                      // Filter icon
                      Container(
                        width: 44.0, height: 44.0,
                        decoration: BoxDecoration(color: Color(0xFFF0F0F0), shape: BoxShape.circle),
                        child: Icon(Icons.filter_list, color: Color(0xFF1A1A1A), size: 22.0),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.0),

                  // Category cards row
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      // Drafts card
                      Expanded(
                        child: InkWell(
                          onTap: () async { context.pushNamed('MonthlyArchive'); },
                          child: Container(
                            height: 120.0,
                            decoration: BoxDecoration(color: Color(0xFF1565A0), borderRadius: BorderRadius.circular(16.0)),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                Icon(Icons.edit_note_rounded, color: Colors.white, size: 32.0),
                                Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                  Text('Drafts', style: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Colors.white, fontSize: 16.0, letterSpacing: 0.0, fontWeight: FontWeight.w600)),
                                  Text('2 notes', style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xCCFFFFFF), fontSize: 12.0, letterSpacing: 0.0)),
                                ]),
                              ]),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.0),
                      // Minutes card
                      Expanded(
                        child: InkWell(
                          onTap: () async { context.pushNamed('MinutesList'); },
                          child: Container(
                            height: 120.0,
                            decoration: BoxDecoration(color: Color(0xFF1565A0), borderRadius: BorderRadius.circular(16.0)),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                Icon(Icons.description_outlined, color: Colors.white, size: 32.0),
                                Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                  Text('Minutes', style: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Colors.white, fontSize: 16.0, letterSpacing: 0.0, fontWeight: FontWeight.w600)),
                                  Text('10 notes', style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xCCFFFFFF), fontSize: 12.0, letterSpacing: 0.0)),
                                ]),
                              ]),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 28.0),

                  // To be Reviewed header
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('To be Reviewed', style: FlutterFlowTheme.of(context).titleLarge.override(fontFamily: 'Outfit', color: Color(0xFF1A1A1A), fontSize: 20.0, letterSpacing: 0.0, fontWeight: FontWeight.bold)),
                    InkWell(
                      onTap: () async { context.pushNamed('MinutesList'); },
                      child: Text('See All', style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF757575), fontSize: 14.0, letterSpacing: 0.0)),
                    ),
                  ]),
                  SizedBox(height: 16.0),

                  // Note card 1 (with red dot)
                  _buildReviewCard(context, title: 'Meeting #3 Agenda', description: 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', date: '12/09/2024', hasNotification: true),
                  SizedBox(height: 12.0),

                  // Note card 2
                  _buildReviewCard(context, title: 'Meeting #3 Agenda', description: 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', date: '12/09/2024', hasNotification: false),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReviewCard(BuildContext context, {required String title, required String description, required String date, required bool hasNotification}) {
    return InkWell(
      onTap: () async { context.pushNamed('NoteDetail'); },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.0), border: Border.all(color: Color(0xFFE0E0E0), width: 1.0)),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Expanded(child: Text(title, style: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), fontSize: 15.0, letterSpacing: 0.0, fontWeight: FontWeight.w600))),
              if (hasNotification) Container(width: 10.0, height: 10.0, decoration: BoxDecoration(color: Color(0xFFE53935), shape: BoxShape.circle)),
            ]),
            SizedBox(height: 8.0),
            // Dotted divider
            CustomPaint(size: Size(double.infinity, 1.0), painter: _DottedLinePainter(color: Color(0xFFE0E0E0))),
            SizedBox(height: 8.0),
            Text(description, maxLines: 3, overflow: TextOverflow.ellipsis, style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF757575), fontSize: 13.0, letterSpacing: 0.0)),
            SizedBox(height: 8.0),
            Text(date, style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xFF9E9E9E), fontSize: 12.0, letterSpacing: 0.0)),
          ]),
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
