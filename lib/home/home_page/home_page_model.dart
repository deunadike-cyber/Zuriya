import '/booking/components/z_my_bookings_card/z_my_bookings_card_widget.dart';
import '/booking/components/z_past_bookings_card/z_past_bookings_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/home/components/z_nawbar/z_nawbar_widget.dart';
import '/home/components/z_services_categories/z_services_categories_widget.dart';
import '/home/components/z_services_horizontal/z_services_horizontal_widget.dart';
import '/home/z_home_page_address/z_home_page_address_widget.dart';
import '/my_notifications/z_notifications_bell/z_notifications_bell_widget.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for zNotificationsBell component.
  late ZNotificationsBellModel zNotificationsBellModel;
  // Model for zHomePageAddress component.
  late ZHomePageAddressModel zHomePageAddressModel;
  // Model for zMyBookingsCard component.
  late ZMyBookingsCardModel zMyBookingsCardModel;
  // Model for zPastBookingsCard component.
  late ZPastBookingsCardModel zPastBookingsCardModel;
  // Models for zServicesHorizontal dynamic component.
  late FlutterFlowDynamicModels<ZServicesHorizontalModel>
      zServicesHorizontalModels1;
  // Models for zServicesHorizontal dynamic component.
  late FlutterFlowDynamicModels<ZServicesHorizontalModel>
      zServicesHorizontalModels2;
  // Models for zServicesHorizontal dynamic component.
  late FlutterFlowDynamicModels<ZServicesHorizontalModel>
      zServicesHorizontalModels3;
  // Model for zServicesCategories component.
  late ZServicesCategoriesModel zServicesCategoriesModel;
  // Model for zNawbar component.
  late ZNawbarModel zNawbarModel;

  @override
  void initState(BuildContext context) {
    zNotificationsBellModel =
        createModel(context, () => ZNotificationsBellModel());
    zHomePageAddressModel = createModel(context, () => ZHomePageAddressModel());
    zMyBookingsCardModel = createModel(context, () => ZMyBookingsCardModel());
    zPastBookingsCardModel =
        createModel(context, () => ZPastBookingsCardModel());
    zServicesHorizontalModels1 =
        FlutterFlowDynamicModels(() => ZServicesHorizontalModel());
    zServicesHorizontalModels2 =
        FlutterFlowDynamicModels(() => ZServicesHorizontalModel());
    zServicesHorizontalModels3 =
        FlutterFlowDynamicModels(() => ZServicesHorizontalModel());
    zServicesCategoriesModel =
        createModel(context, () => ZServicesCategoriesModel());
    zNawbarModel = createModel(context, () => ZNawbarModel());
  }

  @override
  void dispose() {
    zNotificationsBellModel.dispose();
    zHomePageAddressModel.dispose();
    zMyBookingsCardModel.dispose();
    zPastBookingsCardModel.dispose();
    zServicesHorizontalModels1.dispose();
    zServicesHorizontalModels2.dispose();
    zServicesHorizontalModels3.dispose();
    zServicesCategoriesModel.dispose();
    zNawbarModel.dispose();
  }
}
