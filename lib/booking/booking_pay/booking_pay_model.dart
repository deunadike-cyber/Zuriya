import '/booking/components/z_booking_payment/z_booking_payment_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'booking_pay_widget.dart' show BookingPayWidget;
import 'package:flutter/material.dart';

class BookingPayModel extends FlutterFlowModel<BookingPayWidget> {
  ///  Local state fields for this page.

  double? totalPrice;

  ///  State fields for stateful widgets in this page.

  // Model for zBookingPayment component.
  late ZBookingPaymentModel zBookingPaymentModel;

  @override
  void initState(BuildContext context) {
    zBookingPaymentModel = createModel(context, () => ZBookingPaymentModel());
  }

  @override
  void dispose() {
    zBookingPaymentModel.dispose();
  }
}
