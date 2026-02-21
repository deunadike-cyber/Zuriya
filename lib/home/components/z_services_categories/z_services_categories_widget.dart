import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_services_categories_model.dart';
export 'z_services_categories_model.dart';

class ZServicesCategoriesWidget extends StatefulWidget {
  const ZServicesCategoriesWidget({
    super.key,
    this.serviceDoc,
    this.categoryDoc,
    this.categorySelelct,
  });

  final ServicesRecord? serviceDoc;
  final CategoriesRecord? categoryDoc;
  final Future Function(CategoriesRecord categorySelected)? categorySelelct;

  @override
  State<ZServicesCategoriesWidget> createState() =>
      _ZServicesCategoriesWidgetState();
}

class _ZServicesCategoriesWidgetState extends State<ZServicesCategoriesWidget> {
  late ZServicesCategoriesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZServicesCategoriesModel());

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
