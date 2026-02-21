import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'term_of_service_model.dart';
export 'term_of_service_model.dart';

class TermOfServiceWidget extends StatefulWidget {
  const TermOfServiceWidget({super.key});

  static String routeName = 'TermOfService';
  static String routePath = '/termOfService';

  @override
  State<TermOfServiceWidget> createState() => _TermOfServiceWidgetState();
}

class _TermOfServiceWidgetState extends State<TermOfServiceWidget> {
  late TermOfServiceModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermOfServiceModel());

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
            'Terms of Service',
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
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Welcome to Servio, the home service app that connects you with trusted professionals for all your home-related needs. These Terms of Service (\"Terms\") govern your use of the Servio app and services. By accessing or using Servio, you agree to be bound by these Terms. If you do not agree with these Terms, please do not use the app.\n\n1. Acceptance of Terms\nBy downloading, accessing, or using Servio, you confirm that you are at least 18 years old and have the legal capacity to enter into these Terms. If you are using Servio on behalf of an organization, you represent that you have the authority to bind that organization to these Terms.\n\n2. Description of Services\nServio provides a platform that connects users with service providers for home-related tasks, such as cleaning, plumbing, electrical work, gardening, and more. Servio does not directly provide these services but acts as an intermediary between users and service providers.\n\n3. User Accounts\n3.1 Account Creation\nTo use Servio, you must create an account by providing accurate and complete information. You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account.\n\n3.2 Account Suspension\nServio reserves the right to suspend or terminate your account if you violate these Terms or engage in fraudulent or harmful activities.\n\n4. Booking and Payments\n4.1 Booking Services\nYou can book services through the app by selecting the type of service, date, time, and location. Once booked, you will receive a confirmation with details about the service provider.\n\n4.2 Payment\nPayment for services is processed securely through the app. You agree to pay all fees associated with your bookings. Servio may charge a service fee for using the platform.\n\n4.3 Cancellations and Refunds\nYou may cancel or reschedule a booking through the app, subject to the cancellation policy of the service provider. Refunds, if applicable, will be processed in accordance with our Refund Policy.\n\n5. Service Providers\n5.1 Verification\nServio verifies service providers to ensure they meet our quality and safety standards. However, we do not guarantee the quality, safety, or legality of their services.\n\n5.2 Independent Contractors\nService providers are independent contractors and not employees of Servio. You are responsible for your interactions with service providers and for ensuring that the services meet your expectations.\n\n6. User Responsibilities\n6.1 Accurate Information\nYou agree to provide accurate and up-to-date information when using Servio, including your address, payment details, and service requirements.\n\n6.2 Prohibited Activities\nYou may not:\n\nUse Servio for illegal or unauthorized purposes.\n\nHarass, abuse, or harm service providers or other users.\n\nInterfere with the operation of the app or its services.\n\nAttempt to gain unauthorized access to the app or its systems.\n\n7. Intellectual Property\nAll content, trademarks, logos, and software associated with Servio are the property of Servio or its licensors. You may not use, copy, or distribute any content from the app without prior written permission.\n\n8. Limitation of Liability\nServio is not liable for:\n\nAny damages or losses resulting from your use of the app or services.\n\nThe actions or omissions of service providers.\n\nAny third-party claims arising from your use of the app.\n\nTo the fullest extent permitted by law, Servio’s total liability to you for any claims arising out of these Terms or your use of the app shall not exceed the amount you paid for services in the past six months.\n\n9. Indemnification\nYou agree to indemnify and hold Servio, its affiliates, and their respective officers, directors, and employees harmless from any claims, damages, or losses arising out of:\n\nYour use of the app or services.\n\nYour violation of these Terms.\n\nYour interactions with service providers.\n\n10. Termination\nServio may terminate or suspend your access to the app at any time, with or without notice, for any reason, including violation of these Terms. You may also terminate your account by contacting us at support@servio.com.\n\n11. Dispute Resolution\n11.1 Governing Law\nThese Terms are governed by the laws of [Insert Jurisdiction], without regard to its conflict of laws principles.\n\n11.2 Arbitration\nAny disputes arising out of these Terms or your use of Servio shall be resolved through binding arbitration, except for disputes that qualify for small claims court.\n\n12. Changes to These Terms\nServio may update these Terms from time to time. We will notify you of significant changes through the app or via email. Your continued use of Servio after any changes constitutes acceptance of the updated Terms.\n\n13. Contact Us\nIf you have any questions or concerns about these Terms, please contact us at:\n\nEmail: support@servio.com\nAddress: [Insert Company Address]',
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
