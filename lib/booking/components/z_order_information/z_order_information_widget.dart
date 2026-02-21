import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_order_information_model.dart';
export 'z_order_information_model.dart';

class ZOrderInformationWidget extends StatefulWidget {
  const ZOrderInformationWidget({
    super.key,
    required this.serviceDoc,
  });

  final ServicesRecord? serviceDoc;

  @override
  State<ZOrderInformationWidget> createState() =>
      _ZOrderInformationWidgetState();
}

class _ZOrderInformationWidgetState extends State<ZOrderInformationWidget> {
  late ZOrderInformationModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZOrderInformationModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
