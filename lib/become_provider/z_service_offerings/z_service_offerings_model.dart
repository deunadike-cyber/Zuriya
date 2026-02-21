import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'z_service_offerings_widget.dart' show ZServiceOfferingsWidget;
import 'package:flutter/material.dart';

class ZServiceOfferingsModel extends FlutterFlowModel<ZServiceOfferingsWidget> {
  ///  Local state fields for this component.

  ServiceOfferingsRecord? serviceOfferingDoc;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in zServiceOfferings widget.
  ServiceOfferingsRecord? offerings;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for Price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    priceFocusNode?.dispose();
    priceTextController?.dispose();
  }
}
