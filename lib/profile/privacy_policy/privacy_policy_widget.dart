import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'privacy_policy_model.dart';
export 'privacy_policy_model.dart';

class PrivacyPolicyWidget extends StatefulWidget {
  const PrivacyPolicyWidget({super.key});

  static String routeName = 'PrivacyPolicy';
  static String routePath = '/privacyPolicy';

  @override
  State<PrivacyPolicyWidget> createState() => _PrivacyPolicyWidgetState();
}

class _PrivacyPolicyWidgetState extends State<PrivacyPolicyWidget> {
  late PrivacyPolicyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrivacyPolicyModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).optionalColor2,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 54.0,
            icon: Icon(
              FFIcons.karrowLeft,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            'Privacy Policy',
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Thank you for using Servio, the home service app that connects you with trusted professionals for all your home-related needs. Your privacy is important to us, and we are committed to protecting your personal information. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our app and services.\n\nBy using Servio, you agree to the terms of this Privacy Policy. If you do not agree with the terms, please do not use the app.\n\n1. Information We Collect\nWe may collect the following types of information when you use Servio:\n\n1.1 Personal Information\nAccount Information: Name, email address, phone number, and password when you create an account.\n\nProfile Information: Address, payment details, and preferences for services.\n\nService Information: Details about the services you request, such as type of service, date, time, and location.\n\n1.2 Usage Data\nDevice Information: IP address, device type, operating system, and browser type.\n\nApp Activity: Pages visited, features used, and interactions with service providers.\n\nLocation Data: Precise or approximate location to connect you with nearby service providers.\n\n1.3 Communication Data\nMessages, feedback, and reviews exchanged with service providers or our support team.\n\n2. How We Use Your Information\nWe use your information for the following purposes:\n\nTo provide, maintain, and improve our services.\n\nTo process transactions and send booking confirmations.\n\nTo communicate with you about your bookings, updates, and promotions.\n\nTo verify the identity of users and service providers.\n\nTo personalize your experience and recommend relevant services.\n\nTo analyze app usage and improve functionality.\n\nTo comply with legal obligations and enforce our terms of service.\n\n3. How We Share Your Information\nWe may share your information in the following circumstances:\n\nWith Service Providers: To fulfill your service requests, we share necessary details (e.g., name, address, and service requirements) with the assigned professionals.\n\nWith Third-Party Partners: We may share data with payment processors, analytics providers, and marketing partners to support our operations.\n\nFor Legal Reasons: If required by law or to protect our rights, we may disclose information to authorities or in response to legal requests.\n\nWith Your Consent: We may share information with third parties if you explicitly consent.\n\n4. Data Security\nWe implement industry-standard security measures to protect your information, including encryption, secure servers, and access controls. However, no method of transmission over the internet or electronic storage is 100% secure, and we cannot guarantee absolute security.\n\n5. Your Rights and Choices\nYou have the following rights regarding your data:\n\nAccess and Update: You can review and update your account information in the app.\n\nDelete Data: You may request deletion of your account and personal data by contacting us.\n\nOpt-Out: You can opt out of promotional emails or notifications through the app settings.\n\nLocation Services: You can disable location sharing in your device settings, but this may limit app functionality.\n\n6. Data Retention\nWe retain your information only as long as necessary to provide our services, comply with legal obligations, resolve disputes, and enforce agreements. After this period, your data will be deleted or anonymized.\n\n7. Children’s Privacy\nServio is not intended for users under the age of 13. We do not knowingly collect personal information from children. If we become aware that a child has provided us with data, we will take steps to delete it.\n\n8. Third-Party Links\nOur app may contain links to third-party websites or services. This Privacy Policy does not apply to those platforms, and we are not responsible for their privacy practices. Please review their policies before using their services.\n\n9. Changes to This Privacy Policy\nWe may update this Privacy Policy from time to time. If we make significant changes, we will notify you through the app or via email. Your continued use of Servio after any changes constitutes acceptance of the updated policy.\n\n10. Contact Us\nIf you have any questions or concerns about this Privacy Policy or our data practices, please contact us at:\n\nEmail: privacy@servio.com\nAddress: [Insert Company Address]',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
