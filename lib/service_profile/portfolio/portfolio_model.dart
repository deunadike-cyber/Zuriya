import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'portfolio_widget.dart' show PortfolioWidget;
import 'package:flutter/material.dart';

class PortfolioModel extends FlutterFlowModel<PortfolioWidget> {
  ///  Local state fields for this page.

  int? locationType = 0;

  int? serviceRadius = 5;

  int? floorPrice = 5;

  CategoriesRecord? serviceCategory;

  int? stepId = 1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
