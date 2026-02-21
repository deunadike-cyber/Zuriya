import '/flutter_flow/flutter_flow_util.dart';
import '/home/components/z_nawbar/z_nawbar_widget.dart';
import 'incoming_booking_widget.dart' show IncomingBookingWidget;
import 'package:flutter/material.dart';

class IncomingBookingModel extends FlutterFlowModel<IncomingBookingWidget> {
  ///  Local state fields for this page.

  int pageIndex = 0;

  ///  State fields for stateful widgets in this page.

  // Model for zNawbar component.
  late ZNawbarModel zNawbarModel;

  @override
  void initState(BuildContext context) {
    zNawbarModel = createModel(context, () => ZNawbarModel());
  }

  @override
  void dispose() {
    zNawbarModel.dispose();
  }
}
