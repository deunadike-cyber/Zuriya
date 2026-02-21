import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/Zuriya_splash_screen.png',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'Onboarding': ParameterData.none(),
  'emailVerification': (data) async => ParameterData(
        allParams: {
          'userRole': getParameter<String>(data, 'userRole'),
        },
      ),
  'MyPaymentMethods': ParameterData.none(),
  'AddCreditCard': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'Language': ParameterData.none(),
  'Security': ParameterData.none(),
  'Support': ParameterData.none(),
  'Chat': (data) async => ParameterData(
        allParams: {
          'userRef': getParameter<DocumentReference>(data, 'userRef'),
        },
      ),
  'Location': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
          'addressDoc': await getDocumentParameter<AddressesRecord>(
              data, 'addressDoc', AddressesRecord.fromSnapshot),
        },
      ),
  'BookingLocationAndNotes': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
          'serviceOffering': await getDocumentParameter<ServiceOfferingsRecord>(
              data, 'serviceOffering', ServiceOfferingsRecord.fromSnapshot),
        },
      ),
  'AllCategories': ParameterData.none(),
  'MyAddresses': ParameterData.none(),
  'AddAddressMap': (data) async => ParameterData(
        allParams: {
          'backPage': getParameter<int>(data, 'backPage'),
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'AddressDetails': (data) async => ParameterData(
        allParams: {
          'address': getParameter<String>(data, 'address'),
          'geopoint': getParameter<LatLng>(data, 'geopoint'),
          'city': getParameter<String>(data, 'city'),
          'backPage': getParameter<int>(data, 'backPage'),
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'EditAddress': (data) async => ParameterData(
        allParams: {
          'addressDoc': await getDocumentParameter<AddressesRecord>(
              data, 'addressDoc', AddressesRecord.fromSnapshot),
        },
      ),
  'EditAddressMap': (data) async => ParameterData(
        allParams: {
          'addressDoc': await getDocumentParameter<AddressesRecord>(
              data, 'addressDoc', AddressesRecord.fromSnapshot),
        },
      ),
  'CreditCardPage': (data) async => ParameterData(
        allParams: {
          'paymentDoc': await getDocumentParameter<PaymentMethodsRecord>(
              data, 'paymentDoc', PaymentMethodsRecord.fromSnapshot),
        },
      ),
  'MyReviews': ParameterData.none(),
  'DoNotDisturb': ParameterData.none(),
  'DefaultBrowser': ParameterData.none(),
  'OurSocials': ParameterData.none(),
  'Favorites': ParameterData.none(),
  'TopServices': ParameterData.none(),
  'PaymentSetup': (data) async => ParameterData(
        allParams: {
          'serviceCategory': getParameter<String>(data, 'serviceCategory'),
        },
      ),
  'TransactionPage': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'ServiceAddress': ParameterData.none(),
  'ServiceAvailability': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'PricingPayments': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'service_offerings': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'PaymentMethods': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'HomePage': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'SignUp': (data) async => ParameterData(
        allParams: {
          'userRole': getParameter<String>(data, 'userRole'),
        },
      ),
  'SignIn': (data) async => ParameterData(
        allParams: {
          'userRole': getParameter<String>(data, 'userRole'),
        },
      ),
  'Profile': ParameterData.none(),
  'Messages': ParameterData.none(),
  'EditProfile': ParameterData.none(),
  'NotificationsManager': ParameterData.none(),
  'ResetPassword': (data) async => ParameterData(
        allParams: {
          'provider': getParameter<bool>(data, 'provider'),
        },
      ),
  'FAQ': ParameterData.none(),
  'PrivacyPolicy': ParameterData.none(),
  'TermOfService': ParameterData.none(),
  'BookingsDetails': (data) async => ParameterData(
        allParams: {
          'bookingDoc': await getDocumentParameter<MyBookingsRecord>(
              data, 'bookingDoc', MyBookingsRecord.fromSnapshot),
        },
      ),
  'ServicePage': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
          'requiredServiceOffering':
              await getDocumentParameter<ServiceOfferingsRecord>(
                  data,
                  'requiredServiceOffering',
                  ServiceOfferingsRecord.fromSnapshot),
        },
      ),
  'ReviewsList': (data) async => ParameterData(
        allParams: {
          'serviceRef': getParameter<DocumentReference>(data, 'serviceRef'),
        },
      ),
  'BookingPay': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
          'serviceOffering': await getDocumentParameter<ServiceOfferingsRecord>(
              data, 'serviceOffering', ServiceOfferingsRecord.fromSnapshot),
        },
      ),
  'ProgressBooking': ParameterData.none(),
  'SetUpProfile': (data) async => ParameterData(
        allParams: {
          'userRole': getParameter<String>(data, 'userRole'),
        },
      ),
  'RateExperience': (data) async => ParameterData(
        allParams: {
          'bookingDoc': await getDocumentParameter<MyBookingsRecord>(
              data, 'bookingDoc', MyBookingsRecord.fromSnapshot),
        },
      ),
  'MyNotifications': ParameterData.none(),
  'Settings': ParameterData.none(),
  'HelpCenter': ParameterData.none(),
  'SetNewPassword': (data) async => ParameterData(
        allParams: {
          'email': getParameter<String>(data, 'email'),
          'provider': getParameter<bool>(data, 'provider'),
        },
      ),
  'RecomendationsList': ParameterData.none(),
  'Search': ParameterData.none(),
  'SelectService': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'BookingDateTime': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
          'serviceOffering': await getDocumentParameter<ServiceOfferingsRecord>(
              data, 'serviceOffering', ServiceOfferingsRecord.fromSnapshot),
        },
      ),
  'RescheduleBooking': (data) async => ParameterData(
        allParams: {
          'bookingDoc': await getDocumentParameter<MyBookingsRecord>(
              data, 'bookingDoc', MyBookingsRecord.fromSnapshot),
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'Gallery': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'AllCategoriesPage': ParameterData.none(),
  'MainInformation': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'BecomeProvider': ParameterData.none(),
  'PersonalInformation': ParameterData.none(),
  'TermsAndConditions': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'Submitted': ParameterData.none(),
  'ServiceClients': (data) async => ParameterData(
        allParams: {
          'serviceRef': getParameter<DocumentReference>(data, 'serviceRef'),
        },
      ),
  'ServiceDetails': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'PayoutSchedule': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'IncomingBooking': ParameterData.none(),
  'ProfileType': ParameterData.none(),
  'BusinessInformation': ParameterData.none(),
  'Portfolio': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'Services': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'Reviews': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'MyBookings': ParameterData.none(),
  'SelectRole': ParameterData.none(),
  'Appointments': ParameterData.none(),
  'TestServiceOfferings': (data) async => ParameterData(
        allParams: {
          'serviceDoc': await getDocumentParameter<ServicesRecord>(
              data, 'serviceDoc', ServicesRecord.fromSnapshot),
        },
      ),
  'ServicesList': (data) async => ParameterData(
        allParams: {
          'categoryDoc': await getDocumentParameter<CategoriesRecord>(
              data, 'categoryDoc', CategoriesRecord.fromSnapshot),
        },
      ),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
