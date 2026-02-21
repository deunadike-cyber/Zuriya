import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'business_information_widget.dart' show BusinessInformationWidget;
import 'package:flutter/material.dart';

class BusinessInformationModel
    extends FlutterFlowModel<BusinessInformationWidget> {
  ///  Local state fields for this page.

  int? locationType = 0;

  int? serviceRadius = 5;

  int? floorPrice = 5;

  CategoriesRecord? serviceCategory;

  int? stepId = 1;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Title widget.
  FocusNode? titleFocusNode;
  TextEditingController? titleTextController;
  String? Function(BuildContext, String?)? titleTextControllerValidator;
  // State field(s) for Description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titleFocusNode?.dispose();
    titleTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
