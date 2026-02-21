import '/flutter_flow/flutter_flow_util.dart';
import '/register/components/z_email_sign_in/z_email_sign_in_widget.dart';
import 'sign_in_widget.dart' show SignInWidget;
import 'package:flutter/material.dart';

class SignInModel extends FlutterFlowModel<SignInWidget> {
  ///  Local state fields for this page.

  int? pageViewItem = 0;

  ///  State fields for stateful widgets in this page.

  // Model for zEmailSignIn component.
  late ZEmailSignInModel zEmailSignInModel;

  @override
  void initState(BuildContext context) {
    zEmailSignInModel = createModel(context, () => ZEmailSignInModel());
  }

  @override
  void dispose() {
    zEmailSignInModel.dispose();
  }
}
