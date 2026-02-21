import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_service_details_model.dart';
export 'z_service_details_model.dart';

class ZServiceDetailsWidget extends StatefulWidget {
  const ZServiceDetailsWidget({
    super.key,
    required this.serviceDoc,
  });

  final ServicesRecord? serviceDoc;

  @override
  State<ZServiceDetailsWidget> createState() => _ZServiceDetailsWidgetState();
}

class _ZServiceDetailsWidgetState extends State<ZServiceDetailsWidget> {
  late ZServiceDetailsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZServiceDetailsModel());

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
