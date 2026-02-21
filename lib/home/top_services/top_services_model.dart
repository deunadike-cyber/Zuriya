import '/flutter_flow/flutter_flow_util.dart';
import '/home/z_filter_list/z_filter_list_widget.dart';
import 'top_services_widget.dart' show TopServicesWidget;
import 'package:flutter/material.dart';

class TopServicesModel extends FlutterFlowModel<TopServicesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for zFilterList component.
  late ZFilterListModel zFilterListModel;

  @override
  void initState(BuildContext context) {
    zFilterListModel = createModel(context, () => ZFilterListModel());
  }

  @override
  void dispose() {
    zFilterListModel.dispose();
  }
}
