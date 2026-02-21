import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/home/components/z_nawbar/z_nawbar_widget.dart';
import '/profile/components/z_continue_as_provider/z_continue_as_provider_widget.dart';
import '/register/buttons/settings_button/settings_button_widget.dart';
import '/register/buttons/settings_button_vertical/settings_button_vertical_widget.dart';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  Local state fields for this page.

  int todayAppointmentsCount = 0;

  int newBookingCount = 0;

  bool showTodayNotification = false;

  bool showBookingNotification = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Profile widget.
  UsersRecord? user;
  // Stores action output result for [Firestore Query - Query a collection] action in Profile widget.
  int? bookingAlerts;
  // Stores action output result for [Firestore Query - Query a collection] action in Profile widget.
  int? todaysAppointment;
  // Model for MyAddresses.
  late SettingsButtonModel myAddressesModel1;
  // Model for MyAddresses.
  late SettingsButtonModel myAddressesModel2;
  // Model for SettingsButtonVertical component.
  late SettingsButtonVerticalModel settingsButtonVerticalModel1;
  // Model for SettingsButtonVertical component.
  late SettingsButtonVerticalModel settingsButtonVerticalModel2;
  // Model for SettingsButtonVertical component.
  late SettingsButtonVerticalModel settingsButtonVerticalModel3;
  // Model for SettingsButtonVertical component.
  late SettingsButtonVerticalModel settingsButtonVerticalModel4;
  // Model for SettingsButtonVertical component.
  late SettingsButtonVerticalModel settingsButtonVerticalModel5;
  // Model for SettingsButtonVertical component.
  late SettingsButtonVerticalModel settingsButtonVerticalModel6;
  // Model for ProfileInformation.
  late SettingsButtonModel profileInformationModel;
  // Model for ServiceDetail.
  late SettingsButtonModel serviceDetailModel;
  // Model for Availability.
  late SettingsButtonModel availabilityModel;
  // Model for ServiceArea.
  late SettingsButtonModel serviceAreaModel;
  // Model for PricingPayment.
  late SettingsButtonModel pricingPaymentModel;
  // Model for zContinueAsProvider component.
  late ZContinueAsProviderModel zContinueAsProviderModel;
  // Model for MyAddresses.
  late SettingsButtonModel myAddressesModel3;
  // Model for MyAddresses.
  late SettingsButtonModel myAddressesModel4;
  // Model for PaymentMethods.
  late SettingsButtonModel paymentMethodsModel;
  // Model for AppSecurity.
  late SettingsButtonModel appSecurityModel;
  // Model for Settings.
  late SettingsButtonModel settingsModel;
  // Model for Notifications.
  late SettingsButtonModel notificationsModel;
  // Model for LogOut.
  late SettingsButtonModel logOutModel;
  // Model for zNawbar component.
  late ZNawbarModel zNawbarModel;

  @override
  void initState(BuildContext context) {
    myAddressesModel1 = createModel(context, () => SettingsButtonModel());
    myAddressesModel2 = createModel(context, () => SettingsButtonModel());
    settingsButtonVerticalModel1 =
        createModel(context, () => SettingsButtonVerticalModel());
    settingsButtonVerticalModel2 =
        createModel(context, () => SettingsButtonVerticalModel());
    settingsButtonVerticalModel3 =
        createModel(context, () => SettingsButtonVerticalModel());
    settingsButtonVerticalModel4 =
        createModel(context, () => SettingsButtonVerticalModel());
    settingsButtonVerticalModel5 =
        createModel(context, () => SettingsButtonVerticalModel());
    settingsButtonVerticalModel6 =
        createModel(context, () => SettingsButtonVerticalModel());
    profileInformationModel = createModel(context, () => SettingsButtonModel());
    serviceDetailModel = createModel(context, () => SettingsButtonModel());
    availabilityModel = createModel(context, () => SettingsButtonModel());
    serviceAreaModel = createModel(context, () => SettingsButtonModel());
    pricingPaymentModel = createModel(context, () => SettingsButtonModel());
    zContinueAsProviderModel =
        createModel(context, () => ZContinueAsProviderModel());
    myAddressesModel3 = createModel(context, () => SettingsButtonModel());
    myAddressesModel4 = createModel(context, () => SettingsButtonModel());
    paymentMethodsModel = createModel(context, () => SettingsButtonModel());
    appSecurityModel = createModel(context, () => SettingsButtonModel());
    settingsModel = createModel(context, () => SettingsButtonModel());
    notificationsModel = createModel(context, () => SettingsButtonModel());
    logOutModel = createModel(context, () => SettingsButtonModel());
    zNawbarModel = createModel(context, () => ZNawbarModel());
  }

  @override
  void dispose() {
    myAddressesModel1.dispose();
    myAddressesModel2.dispose();
    settingsButtonVerticalModel1.dispose();
    settingsButtonVerticalModel2.dispose();
    settingsButtonVerticalModel3.dispose();
    settingsButtonVerticalModel4.dispose();
    settingsButtonVerticalModel5.dispose();
    settingsButtonVerticalModel6.dispose();
    profileInformationModel.dispose();
    serviceDetailModel.dispose();
    availabilityModel.dispose();
    serviceAreaModel.dispose();
    pricingPaymentModel.dispose();
    zContinueAsProviderModel.dispose();
    myAddressesModel3.dispose();
    myAddressesModel4.dispose();
    paymentMethodsModel.dispose();
    appSecurityModel.dispose();
    settingsModel.dispose();
    notificationsModel.dispose();
    logOutModel.dispose();
    zNawbarModel.dispose();
  }
}
