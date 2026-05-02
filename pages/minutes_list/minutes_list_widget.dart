import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'minutes_list_model.dart';
export 'minutes_list_model.dart';

class MinutesListWidget extends StatefulWidget {
  const MinutesListWidget({super.key});

  static String routeName = 'MinutesList';
  static String routePath = '/minutesList';

  @override
  State<MinutesListWidget> createState() => _MinutesListWidgetState();
}

class _MinutesListWidgetState extends State<MinutesListWidget> {
  late MinutesListModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // Mock data for minute cards
  final List<Map<String, String>> _minutes = [
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
    {'title': 'Meeting #3 Agenda', 'desc': 'Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.', 'date': '12/09/2024'},
  ];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MinutesListModel());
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
                // Header: Back + Avatar
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  InkWell(
                    onTap: () async { context.safePop(); },
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 20.0),
                      SizedBox(width: 8.0),
                      Text('Back', style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), letterSpacing: 0.0, fontWeight: FontWeight.w500)),
                    ]),
                  ),
                  Container(
                    width: 44.0, height: 44.0,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Color(0xFF1565A0), width: 2.0)),
                    child: ClipRRect(borderRadius: BorderRadius.circular(22.0), child: Image.network('https://ui-avatars.com/api/?name=Akinola&background=1565A0&color=fff&size=88', fit: BoxFit.cover)),
                  ),
                ]),
                SizedBox(height: 20.0),

                // Title
                Text('Minutes', style: FlutterFlowTheme.of(context).headlineMedium.override(fontFamily: 'Outfit', color: Color(0xFF1A1A1A), fontSize: 28.0, letterSpacing: 0.0, fontWeight: FontWeight.bold)),
                SizedBox(height: 20.0),

                // Grid of note cards
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.0,
                      mainAxisSpacing: 12.0,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: _minutes.length,
                    itemBuilder: (context, index) {
                      final item = _minutes[index];
                      return InkWell(
                        onTap: () async { context.pushNamed('NoteDetail'); },
                        child: Container(
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.0), border: Border.all(color: Color(0xFFE0E0E0), width: 1.0)),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(12.0, 14.0, 12.0, 14.0),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(item['title']!, style: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), fontSize: 14.0, letterSpacing: 0.0, fontWeight: FontWeight.w600)),
                              SizedBox(height: 8.0),
                              // Dotted divider
                              CustomPaint(size: Size(double.infinity, 1.0), painter: _DottedLinePainter(color: Color(0xFFE0E0E0))),
                              SizedBox(height: 8.0),
                              Expanded(child: Text(item['desc']!, maxLines: 5, overflow: TextOverflow.ellipsis, style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xFF757575), fontSize: 12.0, letterSpacing: 0.0))),
                              SizedBox(height: 6.0),
                              Text(item['date']!, style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xFF9E9E9E), fontSize: 11.0, letterSpacing: 0.0)),
                            ]),
                          ),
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
