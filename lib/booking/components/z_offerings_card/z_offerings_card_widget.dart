import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_offerings_card_model.dart';
export 'z_offerings_card_model.dart';

class ZOfferingsCardWidget extends StatefulWidget {
  const ZOfferingsCardWidget({super.key});

  @override
  State<ZOfferingsCardWidget> createState() => _ZOfferingsCardWidgetState();
}

class _ZOfferingsCardWidgetState extends State<ZOfferingsCardWidget> {
  late ZOfferingsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZOfferingsCardModel());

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
