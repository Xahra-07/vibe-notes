import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'forgot_password_model.dart';
export 'forgot_password_model.dart';

class ForgotPasswordWidget extends StatefulWidget {
  const ForgotPasswordWidget({super.key});

  static String routeName = 'ForgotPassword';
  static String routePath = '/forgotPassword';

  @override
  State<ForgotPasswordWidget> createState() => _ForgotPasswordWidgetState();
}

class _ForgotPasswordWidgetState extends State<ForgotPasswordWidget> {
  late ForgotPasswordModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ForgotPasswordModel());
    _model.emailFieldTextController ??= TextEditingController();
    _model.emailFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFF1A1A1A),
        body: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFF2C2C2C),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1517842645767-c639042777db?w=800',
                    ),
                  ),
                ),
                child: Container(color: Color(0xAA000000)),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.0),
                    topRight: Radius.circular(24.0),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 40.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () async { context.safePop(); },
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 20.0),
                          SizedBox(width: 8.0),
                          Text('Back', style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF1A1A1A), letterSpacing: 0.0, fontWeight: FontWeight.w500)),
                        ]),
                      ),
                      SizedBox(height: 24.0),
                      Text('Forgot Password', style: FlutterFlowTheme.of(context).headlineLarge.override(fontFamily: 'Outfit', color: Color(0xFF1565A0), fontSize: 28.0, letterSpacing: 0.0, fontWeight: FontWeight.bold)),
                      SizedBox(height: 12.0),
                      Text('A password reset link will be sent to your email.', style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF757575), fontSize: 14.0, letterSpacing: 0.0)),
                      SizedBox(height: 20.0),
                      TextFormField(
                        controller: _model.emailFieldTextController,
                        focusNode: _model.emailFieldFocusNode,
                        decoration: InputDecoration(
                          hintText: 'Enter your email address',
                          hintStyle: FlutterFlowTheme.of(context).labelMedium.override(fontFamily: 'Readex Pro', color: Color(0xFF9E9E9E), letterSpacing: 0.0),
                          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 1.0), borderRadius: BorderRadius.circular(8.0)),
                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFF1565A0), width: 1.5), borderRadius: BorderRadius.circular(8.0)),
                          contentPadding: EdgeInsetsDirectional.fromSTEB(16.0, 14.0, 16.0, 14.0),
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(fontFamily: 'Readex Pro', letterSpacing: 0.0),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 24.0),
                      FFButtonWidget(
                        onPressed: () async {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password reset link sent!'), backgroundColor: Color(0xFF1565A0)));
                        },
                        text: 'Submit',
                        options: FFButtonOptions(width: double.infinity, height: 50.0, color: Color(0xFF1565A0), textStyle: FlutterFlowTheme.of(context).titleSmall.override(fontFamily: 'Readex Pro', color: Colors.white, fontSize: 16.0, letterSpacing: 0.0, fontWeight: FontWeight.w600), elevation: 0.0, borderRadius: BorderRadius.circular(25.0)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
