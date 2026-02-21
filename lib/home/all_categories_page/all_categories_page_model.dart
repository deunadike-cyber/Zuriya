import '/flutter_flow/flutter_flow_util.dart';
import '/home/z_service_card/z_service_card_widget.dart';
import 'all_categories_page_widget.dart' show AllCategoriesPageWidget;
import 'package:flutter/material.dart';

class AllCategoriesPageModel extends FlutterFlowModel<AllCategoriesPageWidget> {
  ///  Local state fields for this page.

  bool inProgress = true;

  ///  State fields for stateful widgets in this page.

  // Models for zServiceCard dynamic component.
  late FlutterFlowDynamicModels<ZServiceCardModel> zServiceCardModels;

  @override
  void initState(BuildContext context) {
    zServiceCardModels = FlutterFlowDynamicModels(() => ZServiceCardModel());
  }

  @override
  void dispose() {
    zServiceCardModels.dispose();
  }
}
