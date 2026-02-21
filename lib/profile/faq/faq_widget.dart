import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/profile/components/z_faq_card/z_faq_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'faq_model.dart';
export 'faq_model.dart';

class FaqWidget extends StatefulWidget {
  const FaqWidget({super.key});

  static String routeName = 'FAQ';
  static String routePath = '/faq';

  @override
  State<FaqWidget> createState() => _FaqWidgetState();
}

class _FaqWidgetState extends State<FaqWidget> {
  late FaqModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FaqModel());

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
            'FAQ',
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
              wrapWithModel(
                model: _model.zFaqCardModel1,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'Who is BraiderHub?',
                  answer:
                      'BraiderHub is a modern beauty marketplace that connects clients with verified, skilled hair braiders and stylists across the UK. We make it easy to discover trusted braiders, compare services, view portfolios, and book appointments instantly.\n\nOur platform is built to support both clients and stylists, giving clients a seamless booking experience, and giving braiders the tools they need to grow, manage, and scale their business professionally.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel2,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'How do I book a service on BraiderHub?',
                  answer:
                      'Just find the style you want, choose a braider you like, pick a time, and confirm, that’s it. Your booking is locked in, and we’ll handle the reminders so you don’t forget your appointment.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel3,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'Are the service providers on BraiderHub verified?',
                  answer:
                      'BraiderHub is a marketplace connecting clients with highly skilled braiding and Afro-hair stylists. Whether you need box braids, knotless braids, dreadlocks, sew-ins, wig installs, or more, we make it easy to find, book, and pay for reliable stylists near you (or mobile stylists who’ll come to you).\n\nWe carefully vet all stylists on the platform to ensure high quality and professionalism.\n\nOur mission is to make protective and Afro-textured hair services more accessible, convenient, and trusted.\n\nWe support both mobile stylists (who visit clients) and salon-based braiders, giving you flexibility and choice.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel4,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'Can I schedule recurring services?',
                  answer:
                      'Absolutely! Servio allows you to schedule recurring services, such as weekly cleaning or monthly maintenance, so you don’t have to worry about booking the same service repeatedly.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel5,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'How do I pay for services on Servio?',
                  answer:
                      'Servio offers secure in-app payments. You can pay using credit/debit cards, digital wallets, or other supported payment methods. Payment is only processed once the service is completed to your satisfaction.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel6,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'What if I need to cancel or reschedule a booking?',
                  answer:
                      'You can easily cancel or reschedule your booking through the app. Just go to your bookings, select the service, and choose the option to cancel or reschedule. Please check our cancellation policy for any applicable fees.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel7,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'How are service providers rated on Servio?',
                  answer:
                      'After each service, users can rate and review their experience with the service provider. These ratings help maintain quality and assist other users in choosing the best professionals for their needs.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel8,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'Is Servio available in my area?',
                  answer:
                      'Servio is continuously expanding to new areas. To check if we’re available in your location, simply enter your address in the app, and it will show you the services available near you.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel9,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'What if I’m not satisfied with the service?',
                  answer:
                      'Your satisfaction is our priority. If you’re not happy with the service, please contact our support team through the app, and we’ll work with you to resolve the issue or provide a refund if applicable.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel10,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'Does Servio offer emergency services?',
                  answer:
                      'Yes, Servio offers emergency services for urgent needs like plumbing leaks or electrical issues. Simply select the “Emergency” option when booking, and we’ll connect you with an available professional as quickly as possible.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel11,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'How much does it cost to use Servio?',
                  answer:
                      'Servio is free to download and use. You only pay for the services you book, and the cost varies depending on the type of service and its duration. Transparent pricing is displayed before you confirm your booking.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel12,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'What types of services does Servio offer?',
                  answer:
                      'Servio offers a wide range of home services, including cleaning, plumbing, electrical work, gardening, pest control, appliance repair, painting, and more. New services are added regularly based on user demand.',
                ),
              ),
              wrapWithModel(
                model: _model.zFaqCardModel13,
                updateCallback: () => safeSetState(() {}),
                child: ZFaqCardWidget(
                  question: 'How do I contact Servio customer support?',
                  answer:
                      'You can reach our customer support team 24/7 through the “Help” section in the app or by emailing support@servio.com. We’re here to assist you with any questions or concerns.',
                ),
              ),
            ]
                .divide(SizedBox(height: 15.0))
                .addToStart(SizedBox(height: 15.0))
                .addToEnd(SizedBox(height: 15.0)),
          ),
        ),
      ),
    );
  }
}
