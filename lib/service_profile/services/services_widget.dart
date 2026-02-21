import '/backend/backend.dart';
import '/become_provider/z_service_offerings/z_service_offerings_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:collection/collection.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'services_model.dart';
export 'services_model.dart';

class ServicesWidget extends StatefulWidget {
  const ServicesWidget({
    super.key,
    required this.serviceDoc,
  });

  final ServicesRecord? serviceDoc;

  static String routeName = 'Services';
  static String routePath = '/services';

  @override
  State<ServicesWidget> createState() => _ServicesWidgetState();
}

class _ServicesWidgetState extends State<ServicesWidget> {
  late ServicesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ServicesModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.serviceOfferin = await queryServiceOfferingsRecordOnce(
        parent: widget.serviceDoc?.reference,
      );
      _model.serviceOfferingsDocs =
          _model.serviceOfferin!.toList().cast<ServiceOfferingsRecord>();
      safeSetState(() {});
      for (int loop1Index = 0;
          loop1Index < _model.serviceOfferingsDocs.length;
          loop1Index++) {
        final currentLoop1Item = _model.serviceOfferingsDocs[loop1Index];
        _model.addToServiceOfferingItems(ServiceOfferingStruct(
          categoryName: currentLoop1Item.serviceCategory,
          serviceName: currentLoop1Item.serviceName,
          price: currentLoop1Item.price,
          durationMins: currentLoop1Item.durationMins,
        ));
        safeSetState(() {});
      }
    });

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
            'Service Offerings (V2)',
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                  ),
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
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: StreamBuilder<List<CategoriesRecord>>(
                stream: queryCategoriesRecord(),
                builder: (context, snapshot) {
                  // Customize what your widget looks like when it's loading.
                  if (!snapshot.hasData) {
                    return Center(
                      child: SizedBox(
                        width: 35.0,
                        height: 35.0,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    );
                  }
                  List<CategoriesRecord> columnCategoriesRecordList =
                      snapshot.data!;

                  return SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: List.generate(columnCategoriesRecordList.length,
                              (columnIndex) {
                        final columnCategoriesRecord =
                            columnCategoriesRecordList[columnIndex];
                        return Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).optionalColor,
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            child: Container(
                              width: double.infinity,
                              color: Color(0x00000000),
                              child: ExpandableNotifier(
                                initialExpanded: false,
                                child: ExpandablePanel(
                                  header: Text(
                                    columnCategoriesRecord.category,
                                    style: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                          ),
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                          lineHeight: 1.0,
                                        ),
                                  ),
                                  collapsed: Container(
                                    width: double.infinity,
                                    height: 1.0,
                                    decoration: BoxDecoration(),
                                  ),
                                  expanded: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 8.0, 0.0, 0.0),
                                    child: Builder(
                                      builder: (context) {
                                        final serviceOfferings =
                                            columnCategoriesRecord.offerings
                                                .toList();

                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: List.generate(
                                              serviceOfferings.length,
                                              (serviceOfferingsIndex) {
                                            final serviceOfferingsItem =
                                                serviceOfferings[
                                                    serviceOfferingsIndex];
                                            return wrapWithModel(
                                              model: _model
                                                  .zServiceOfferingsModels
                                                  .getModel(
                                                serviceOfferingsItem,
                                                serviceOfferingsIndex,
                                              ),
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: ZServiceOfferingsWidget(
                                                key: Key(
                                                  'Keyra0_${serviceOfferingsItem}',
                                                ),
                                                offering: serviceOfferingsItem,
                                                category: columnCategoriesRecord
                                                    .category,
                                                serviceDoc: widget.serviceDoc,
                                                itemAdded: _model
                                                    .serviceOfferingItems
                                                    .contains(
                                                        ServiceOfferingStruct(
                                                  categoryName:
                                                      columnCategoriesRecord
                                                          .category,
                                                  serviceName:
                                                      serviceOfferingsItem,
                                                  price: double.tryParse(_model
                                                          .zServiceOfferingsModels
                                                          .getValueAtIndex(
                                                        serviceOfferingsIndex,
                                                        (m) => m
                                                            .priceTextController
                                                            .text,
                                                      ) ??
                                                      ''),
                                                  durationMins: _model
                                                      .zServiceOfferingsModels
                                                      .getValueAtIndex(
                                                    serviceOfferingsIndex,
                                                    (m) => m.dropDownValue,
                                                  ),
                                                )),
                                                addItem: () async {
                                                  _model
                                                      .addToServiceOfferingItems(
                                                          ServiceOfferingStruct(
                                                    categoryName:
                                                        columnCategoriesRecord
                                                            .category,
                                                    serviceName:
                                                        serviceOfferingsItem,
                                                    price: double.tryParse(_model
                                                            .zServiceOfferingsModels
                                                            .getValueAtIndex(
                                                          serviceOfferingsIndex,
                                                          (m) => m
                                                              .priceTextController
                                                              .text,
                                                        ) ??
                                                        ''),
                                                    durationMins: _model
                                                        .zServiceOfferingsModels
                                                        .getValueAtIndex(
                                                      serviceOfferingsIndex,
                                                      (m) => m.dropDownValue,
                                                    ),
                                                  ));
                                                  safeSetState(() {});
                                                },
                                                removeItem: () async {
                                                  _model
                                                      .removeFromServiceOfferingItems(
                                                          ServiceOfferingStruct(
                                                    categoryName:
                                                        columnCategoriesRecord
                                                            .category,
                                                    serviceName:
                                                        serviceOfferingsItem,
                                                    price: double.tryParse(_model
                                                            .zServiceOfferingsModels
                                                            .getValueAtIndex(
                                                          serviceOfferingsIndex,
                                                          (m) => m
                                                              .priceTextController
                                                              .text,
                                                        ) ??
                                                        ''),
                                                    durationMins: _model
                                                        .zServiceOfferingsModels
                                                        .getValueAtIndex(
                                                      serviceOfferingsIndex,
                                                      (m) => m.dropDownValue,
                                                    ),
                                                  ));
                                                  safeSetState(() {});
                                                },
                                              ),
                                            );
                                          }).divide(SizedBox(height: 16.0)),
                                        );
                                      },
                                    ),
                                  ),
                                  theme: ExpandableThemeData(
                                    tapHeaderToExpand: true,
                                    tapBodyToExpand: true,
                                    tapBodyToCollapse: false,
                                    headerAlignment:
                                        ExpandablePanelHeaderAlignment.center,
                                    hasIcon: true,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      })
                          .divide(SizedBox(height: 12.0))
                          .addToStart(SizedBox(height: 16.0))
                          .addToEnd(SizedBox(height: 112.0)),
                    ),
                  );
                },
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).optionalColor2,
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: FFButtonWidget(
                          onPressed: () async {
                            for (int loop1Index = 0;
                                loop1Index < _model.serviceOfferingItems.length;
                                loop1Index++) {
                              final currentLoop1Item =
                                  _model.serviceOfferingItems[loop1Index];

                              await _model.serviceOfferingsDocs
                                  .elementAtOrNull(loop1Index)!
                                  .reference
                                  .update(createServiceOfferingsRecordData());
                            }
                            context.safePop();
                          },
                          text: 'Next',
                          options: FFButtonOptions(
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFF141414),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).info,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderRadius: BorderRadius.circular(100.0),
                          ),
                          showLoadingIndicator: false,
                        ),
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
