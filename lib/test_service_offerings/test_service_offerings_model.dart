import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'test_service_offerings_widget.dart' show TestServiceOfferingsWidget;
import 'package:flutter/material.dart';

class TestServiceOfferingsModel
    extends FlutterFlowModel<TestServiceOfferingsWidget> {
  ///  Local state fields for this page.

  List<ServiceOfferingsRecord> servicesOfferingssss = [];
  void addToServicesOfferingssss(ServiceOfferingsRecord item) =>
      servicesOfferingssss.add(item);
  void removeFromServicesOfferingssss(ServiceOfferingsRecord item) =>
      servicesOfferingssss.remove(item);
  void removeAtIndexFromServicesOfferingssss(int index) =>
      servicesOfferingssss.removeAt(index);
  void insertAtIndexInServicesOfferingssss(
          int index, ServiceOfferingsRecord item) =>
      servicesOfferingssss.insert(index, item);
  void updateServicesOfferingssssAtIndex(
          int index, Function(ServiceOfferingsRecord) updateFn) =>
      servicesOfferingssss[index] = updateFn(servicesOfferingssss[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in TestServiceOfferings widget.
  List<ServiceOfferingsRecord>? testDocs;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
