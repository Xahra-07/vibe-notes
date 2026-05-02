import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'note_card_model.dart';
export 'note_card_model.dart';

/// Reusable note card component used in Dashboard and Minutes List.
/// Pass in title, description, date, and optional notification dot.
class NoteCardWidget extends StatefulWidget {
  const NoteCardWidget({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    this.showNotificationDot = false,
    this.onTap,
  });

  final String title;
  final String description;
  final String date;
  final bool showNotificationDot;
  final Future Function()? onTap;

  @override
  State<NoteCardWidget> createState() => _NoteCardWidgetState();
}

class _NoteCardWidgetState extends State<NoteCardWidget> {
  late NoteCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoteCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async { if (widget.onTap != null) await widget.onTap!(); },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: Color(0xFFE0E0E0), width: 1.0),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(14.0, 14.0, 14.0, 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Expanded(child: Text(widget.title, style: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), fontSize: 14.0, letterSpacing: 0.0, fontWeight: FontWeight.w600))),
                if (widget.showNotificationDot) Container(width: 10.0, height: 10.0, decoration: BoxDecoration(color: Color(0xFFE53935), shape: BoxShape.circle)),
              ]),
              SizedBox(height: 8.0),
              CustomPaint(size: Size(double.infinity, 1.0), painter: _DottedLinePainter(color: Color(0xFFE0E0E0))),
              SizedBox(height: 8.0),
              Text(widget.description, maxLines: 4, overflow: TextOverflow.ellipsis, style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xFF757575), fontSize: 12.0, letterSpacing: 0.0)),
              SizedBox(height: 8.0),
              Text(widget.date, style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xFF9E9E9E), fontSize: 11.0, letterSpacing: 0.0)),
            ],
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
