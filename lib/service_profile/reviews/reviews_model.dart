import '/flutter_flow/flutter_flow_util.dart';
import '/service/z_service_reviews_list/z_service_reviews_list_widget.dart';
import 'reviews_widget.dart' show ReviewsWidget;
import 'package:flutter/material.dart';

class ReviewsModel extends FlutterFlowModel<ReviewsWidget> {
  ///  Local state fields for this page.

  int pageIndex = 0;

  ///  State fields for stateful widgets in this page.

  // Model for zServiceReviewsList component.
  late ZServiceReviewsListModel zServiceReviewsListModel;

  @override
  void initState(BuildContext context) {
    zServiceReviewsListModel =
        createModel(context, () => ZServiceReviewsListModel());
  }

  @override
  void dispose() {
    zServiceReviewsListModel.dispose();
  }
}
