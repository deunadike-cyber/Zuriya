import '/booking/components/z_my_bookings_card/z_my_bookings_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/home/components/z_nawbar/z_nawbar_widget.dart';
import 'my_bookings_widget.dart' show MyBookingsWidget;
import 'package:flutter/material.dart';

class MyBookingsModel extends FlutterFlowModel<MyBookingsWidget> {
  ///  Local state fields for this page.

  int pageIndex = 0;

  ///  State fields for stateful widgets in this page.

  // Models for zMyBookingsCard dynamic component.
  late FlutterFlowDynamicModels<ZMyBookingsCardModel> zMyBookingsCardModels;
  // Model for zNawbar component.
  late ZNawbarModel zNawbarModel;

  @override
  void initState(BuildContext context) {
    zMyBookingsCardModels =
        FlutterFlowDynamicModels(() => ZMyBookingsCardModel());
    zNawbarModel = createModel(context, () => ZNawbarModel());
  }

  @override
  void dispose() {
    zMyBookingsCardModels.dispose();
    zNawbarModel.dispose();
  }
}
