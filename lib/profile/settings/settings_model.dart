import '/flutter_flow/flutter_flow_util.dart';
import '/register/buttons/text_right/text_right_widget.dart';
import '/index.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:flutter/material.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextRight component.
  late TextRightModel textRightModel1;
  // Model for TextRight component.
  late TextRightModel textRightModel2;
  // Model for TextRight component.
  late TextRightModel textRightModel3;
  // Model for TextRight component.
  late TextRightModel textRightModel4;

  @override
  void initState(BuildContext context) {
    textRightModel1 = createModel(context, () => TextRightModel());
    textRightModel2 = createModel(context, () => TextRightModel());
    textRightModel3 = createModel(context, () => TextRightModel());
    textRightModel4 = createModel(context, () => TextRightModel());
  }

  @override
  void dispose() {
    textRightModel1.dispose();
    textRightModel2.dispose();
    textRightModel3.dispose();
    textRightModel4.dispose();
  }
}
