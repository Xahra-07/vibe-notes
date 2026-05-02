import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'monthly_archive_model.dart';
export 'monthly_archive_model.dart';

class MonthlyArchiveWidget extends StatefulWidget {
  const MonthlyArchiveWidget({super.key});

  static String routeName = 'MonthlyArchive';
  static String routePath = '/monthlyArchive';

  @override
  State<MonthlyArchiveWidget> createState() => _MonthlyArchiveWidgetState();
}

class _MonthlyArchiveWidgetState extends State<MonthlyArchiveWidget> {
  late MonthlyArchiveModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // Mock data for month cards
  final List<Map<String, dynamic>> _months = [
    {'month': 'Jan 2024', 'count': 4},
    {'month': 'Feb 2024', 'count': 7},
    {'month': 'Mar 2024', 'count': 4},
    {'month': 'Apr 2024', 'count': 7},
    {'month': 'May 2024', 'count': 4},
    {'month': 'June 2024', 'count': 7},
    {'month': 'July 2024', 'count': 4},
    {'month': 'Aug 2024', 'count': 7},
    {'month': 'Sep 2024', 'count': 7},
  ];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MonthlyArchiveModel());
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
                SizedBox(height: 24.0),

                // Month grid
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.0,
                      mainAxisSpacing: 12.0,
                      childAspectRatio: 1.7,
                    ),
                    itemCount: _months.length,
                    itemBuilder: (context, index) {
                      final item = _months[index];
                      return InkWell(
                        onTap: () async { context.pushNamed('MinutesList'); },
                        child: Container(
                          decoration: BoxDecoration(color: Color(0xFF1565A0), borderRadius: BorderRadius.circular(16.0)),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                              Text(item['month'], style: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Colors.white, fontSize: 16.0, letterSpacing: 0.0, fontWeight: FontWeight.w600)),
                              SizedBox(height: 4.0),
                              Text('${item['count']} notes', style: FlutterFlowTheme.of(context).bodySmall.override(fontFamily: 'Readex Pro', color: Color(0xCCFFFFFF), fontSize: 13.0, letterSpacing: 0.0)),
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
