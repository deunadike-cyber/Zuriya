import '/flutter_flow/flutter_flow_util.dart';
import '/register/components/z_email_sign_up/z_email_sign_up_widget.dart';
import 'sign_up_widget.dart' show SignUpWidget;
import 'package:flutter/material.dart';

class SignUpModel extends FlutterFlowModel<SignUpWidget> {
  ///  Local state fields for this page.

  int? pageViewItem = 0;

  ///  State fields for stateful widgets in this page.

  // Model for zEmailSignUp component.
  late ZEmailSignUpModel zEmailSignUpModel;

  @override
  void initState(BuildContext context) {
    zEmailSignUpModel = createModel(context, () => ZEmailSignUpModel());
  }

  @override
  void dispose() {
    zEmailSignUpModel.dispose();
  }
}
