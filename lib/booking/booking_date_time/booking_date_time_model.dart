import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'booking_date_time_widget.dart' show BookingDateTimeWidget;
import 'package:flutter/material.dart';

class BookingDateTimeModel extends FlutterFlowModel<BookingDateTimeWidget> {
  ///  Local state fields for this page.

  DateTime? bookingDate;

  DateTime? bookingTime;

  int? workingHours = 1;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {}
}
