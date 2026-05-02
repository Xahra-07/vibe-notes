import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/components/note_actions_sheet/note_actions_sheet_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'note_detail_model.dart';
export 'note_detail_model.dart';

class NoteDetailWidget extends StatefulWidget {
  const NoteDetailWidget({super.key});

  static String routeName = 'NoteDetail';
  static String routePath = '/noteDetail';

  @override
  State<NoteDetailWidget> createState() => _NoteDetailWidgetState();
}

class _NoteDetailWidgetState extends State<NoteDetailWidget> {
  late NoteDetailModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoteDetailModel());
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
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await showModalBottomSheet(
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              enableDrag: true,
              context: context,
              builder: (context) {
                return GestureDetector(
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: Padding(
                    padding: MediaQuery.viewInsetsOf(context),
                    child: NoteActionsSheetWidget(),
                  ),
                );
              },
            );
          },
          backgroundColor: Color(0xFF1565A0),
          elevation: 4.0,
          child: Icon(Icons.more_horiz, color: Colors.white, size: 28.0),
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 80.0),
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

                  // Note title
                  Text(
                    'Meeting #1 Agenda',
                    style: FlutterFlowTheme.of(context).headlineLarge.override(fontFamily: 'Outfit', color: Color(0xFF1A1A1A), fontSize: 26.0, letterSpacing: 0.0, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16.0),

                  // Section 1 content
                  Text(
                    'My journey to South Korea began in the bustling capital city of Seoul. The vibrant streets of Myeongdong welcomed me with their energetic atmosphere and endless shopping opportunities. I couldn\'t resist indulging in some delicious street food, savoring the flavors of spicy tteokbokki and crispy fried chicken.',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF424242), fontSize: 14.0, letterSpacing: 0.0, height: 1.6),
                  ),
                  SizedBox(height: 20.0),

                  // Dotted divider
                  CustomPaint(size: Size(double.infinity, 1.0), painter: _DottedLinePainter(color: Color(0xFFE0E0E0))),
                  SizedBox(height: 20.0),

                  // Section 2 content
                  Text(
                    'In the afternoon, I visited the historic Gyeongbokgung Palace, where I marveled at the intricate architecture and learned about Korea\'s rich cultural heritage. As night fell, I ventured to the lively Hongdae district, where talented street performers entertained the crowds with their captivating performances. Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items. Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items. Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF424242), fontSize: 14.0, letterSpacing: 0.0, height: 1.6),
                  ),
                  SizedBox(height: 24.0),

                  // Last edited footer
                  Text(
                    'Last edited on 19/3/2024 (Ver. 2)',
                    style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xFF9E9E9E), fontSize: 12.0, letterSpacing: 0.0, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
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
