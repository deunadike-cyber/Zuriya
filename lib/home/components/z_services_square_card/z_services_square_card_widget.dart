import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_services_square_card_model.dart';
export 'z_services_square_card_model.dart';

class ZServicesSquareCardWidget extends StatefulWidget {
  const ZServicesSquareCardWidget({
    super.key,
    required this.serviceDoc,
  });

  final ServicesRecord? serviceDoc;

  @override
  State<ZServicesSquareCardWidget> createState() =>
      _ZServicesSquareCardWidgetState();
}

class _ZServicesSquareCardWidgetState extends State<ZServicesSquareCardWidget> {
  late ZServicesSquareCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZServicesSquareCardModel());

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
