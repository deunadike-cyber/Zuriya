import '/backend/backend.dart';
import '/become_provider/z_service_offerings/z_service_offerings_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'services_widget.dart' show ServicesWidget;
import 'package:flutter/material.dart';

class ServicesModel extends FlutterFlowModel<ServicesWidget> {
  ///  Local state fields for this page.

  int? locationType = 0;

  int? serviceRadius = 5;

  int? floorPrice = 5;

  CategoriesRecord? serviceCategory;

  int? stepId = 1;

  List<ServiceOfferingStruct> serviceOfferingItems = [];
  void addToServiceOfferingItems(ServiceOfferingStruct item) =>
      serviceOfferingItems.add(item);
  void removeFromServiceOfferingItems(ServiceOfferingStruct item) =>
      serviceOfferingItems.remove(item);
  void removeAtIndexFromServiceOfferingItems(int index) =>
      serviceOfferingItems.removeAt(index);
  void insertAtIndexInServiceOfferingItems(
          int index, ServiceOfferingStruct item) =>
      serviceOfferingItems.insert(index, item);
  void updateServiceOfferingItemsAtIndex(
          int index, Function(ServiceOfferingStruct) updateFn) =>
      serviceOfferingItems[index] = updateFn(serviceOfferingItems[index]);

  List<ServiceOfferingsRecord> serviceOfferingsDocs = [];
  void addToServiceOfferingsDocs(ServiceOfferingsRecord item) =>
      serviceOfferingsDocs.add(item);
  void removeFromServiceOfferingsDocs(ServiceOfferingsRecord item) =>
      serviceOfferingsDocs.remove(item);
  void removeAtIndexFromServiceOfferingsDocs(int index) =>
      serviceOfferingsDocs.removeAt(index);
  void insertAtIndexInServiceOfferingsDocs(
          int index, ServiceOfferingsRecord item) =>
      serviceOfferingsDocs.insert(index, item);
  void updateServiceOfferingsDocsAtIndex(
          int index, Function(ServiceOfferingsRecord) updateFn) =>
      serviceOfferingsDocs[index] = updateFn(serviceOfferingsDocs[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Services widget.
  List<ServiceOfferingsRecord>? serviceOfferin;
  // Models for zServiceOfferings dynamic component.
  late FlutterFlowDynamicModels<ZServiceOfferingsModel> zServiceOfferingsModels;

  @override
  void initState(BuildContext context) {
    zServiceOfferingsModels =
        FlutterFlowDynamicModels(() => ZServiceOfferingsModel());
  }

  @override
  void dispose() {
    zServiceOfferingsModels.dispose();
  }
}
