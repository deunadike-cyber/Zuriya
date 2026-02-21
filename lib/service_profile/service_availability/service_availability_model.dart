import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'service_availability_widget.dart' show ServiceAvailabilityWidget;
import 'package:flutter/material.dart';

class ServiceAvailabilityModel
    extends FlutterFlowModel<ServiceAvailabilityWidget> {
  ///  Local state fields for this page.

  double? floorPrice;

  List<DateTime> availableDates = [];
  void addToAvailableDates(DateTime item) => availableDates.add(item);
  void removeFromAvailableDates(DateTime item) => availableDates.remove(item);
  void removeAtIndexFromAvailableDates(int index) =>
      availableDates.removeAt(index);
  void insertAtIndexInAvailableDates(int index, DateTime item) =>
      availableDates.insert(index, item);
  void updateAvailableDatesAtIndex(int index, Function(DateTime) updateFn) =>
      availableDates[index] = updateFn(availableDates[index]);

  List<AvailableTimeStruct> availableTimes = [];
  void addToAvailableTimes(AvailableTimeStruct item) =>
      availableTimes.add(item);
  void removeFromAvailableTimes(AvailableTimeStruct item) =>
      availableTimes.remove(item);
  void removeAtIndexFromAvailableTimes(int index) =>
      availableTimes.removeAt(index);
  void insertAtIndexInAvailableTimes(int index, AvailableTimeStruct item) =>
      availableTimes.insert(index, item);
  void updateAvailableTimesAtIndex(
          int index, Function(AvailableTimeStruct) updateFn) =>
      availableTimes[index] = updateFn(availableTimes[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
