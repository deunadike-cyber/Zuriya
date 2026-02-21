import '/backend/backend.dart';
import '/become_provider/z_service_offerings/z_service_offerings_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'main_information_widget.dart' show MainInformationWidget;
import 'package:flutter/material.dart';

class MainInformationModel extends FlutterFlowModel<MainInformationWidget> {
  ///  Local state fields for this page.

  int? locationType = 0;

  List<ServicesRecord> selectedServiceCategory = [];
  void addToSelectedServiceCategory(ServicesRecord item) =>
      selectedServiceCategory.add(item);
  void removeFromSelectedServiceCategory(ServicesRecord item) =>
      selectedServiceCategory.remove(item);
  void removeAtIndexFromSelectedServiceCategory(int index) =>
      selectedServiceCategory.removeAt(index);
  void insertAtIndexInSelectedServiceCategory(int index, ServicesRecord item) =>
      selectedServiceCategory.insert(index, item);
  void updateSelectedServiceCategoryAtIndex(
          int index, Function(ServicesRecord) updateFn) =>
      selectedServiceCategory[index] = updateFn(selectedServiceCategory[index]);

  ServicesRecord? serviceDoc;

  String? serviceCoverPhoto;

  List<FFUploadedFile> portfolioLocalFiles = [];
  void addToPortfolioLocalFiles(FFUploadedFile item) =>
      portfolioLocalFiles.add(item);
  void removeFromPortfolioLocalFiles(FFUploadedFile item) =>
      portfolioLocalFiles.remove(item);
  void removeAtIndexFromPortfolioLocalFiles(int index) =>
      portfolioLocalFiles.removeAt(index);
  void insertAtIndexInPortfolioLocalFiles(int index, FFUploadedFile item) =>
      portfolioLocalFiles.insert(index, item);
  void updatePortfolioLocalFilesAtIndex(
          int index, Function(FFUploadedFile) updateFn) =>
      portfolioLocalFiles[index] = updateFn(portfolioLocalFiles[index]);

  List<String> portfolioUrls = [];
  void addToPortfolioUrls(String item) => portfolioUrls.add(item);
  void removeFromPortfolioUrls(String item) => portfolioUrls.remove(item);
  void removeAtIndexFromPortfolioUrls(int index) =>
      portfolioUrls.removeAt(index);
  void insertAtIndexInPortfolioUrls(int index, String item) =>
      portfolioUrls.insert(index, item);
  void updatePortfolioUrlsAtIndex(int index, Function(String) updateFn) =>
      portfolioUrls[index] = updateFn(portfolioUrls[index]);

  List<DateTime> availableDates = [];
  void addToAvailableDates(DateTime item) => availableDates.add(item);
  void removeFromAvailableDates(DateTime item) => availableDates.remove(item);
  void removeAtIndexFromAvailableDates(int index) =>
      availableDates.removeAt(index);
  void insertAtIndexInAvailableDates(int index, DateTime item) =>
      availableDates.insert(index, item);
  void updateAvailableDatesAtIndex(int index, Function(DateTime) updateFn) =>
      availableDates[index] = updateFn(availableDates[index]);

  List<AvailableTimeStruct> availableTimes = [];
  void addToAvailableTimes(AvailableTimeStruct item) =>
      availableTimes.add(item);
  void removeFromAvailableTimes(AvailableTimeStruct item) =>
      availableTimes.remove(item);
  void removeAtIndexFromAvailableTimes(int index) =>
      availableTimes.removeAt(index);
  void insertAtIndexInAvailableTimes(int index, AvailableTimeStruct item) =>
      availableTimes.insert(index, item);
  void updateAvailableTimesAtIndex(
          int index, Function(AvailableTimeStruct) updateFn) =>
      availableTimes[index] = updateFn(availableTimes[index]);

  List<ServiceOfferingStruct> serviceOfferingItems = [];
  void addToServiceOfferingItems(ServiceOfferingStruct item) =>
      serviceOfferingItems.add(item);
  void removeFromServiceOfferingItems(ServiceOfferingStruct item) =>
      serviceOfferingItems.remove(item);
  void removeAtIndexFromServiceOfferingItems(int index) =>
      serviceOfferingItems.removeAt(index);
  void insertAtIndexInServiceOfferingItems(
          int index, ServiceOfferingStruct item) =>
      serviceOfferingItems.insert(index, item);
  void updateServiceOfferingItemsAtIndex(
          int index, Function(ServiceOfferingStruct) updateFn) =>
      serviceOfferingItems[index] = updateFn(serviceOfferingItems[index]);

  FFUploadedFile? pickedFile;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in MainInformation widget.
  ServicesRecord? existingServiceDoc;
  // Stores action output result for [Backend Call - Create Document] action in MainInformation widget.
  ServicesRecord? newServiceDoc;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for Title widget.
  FocusNode? titleFocusNode;
  TextEditingController? titleTextController;
  String? Function(BuildContext, String?)? titleTextControllerValidator;
  String? _titleTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter a service name.';
    }

    return null;
  }

  // State field(s) for Description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  String? _descriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Service description cannot be empty.';
    }

    return null;
  }

  bool isDataUploading_uploadDataVc6 = false;
  FFUploadedFile uploadedLocalFile_uploadDataVc6 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataVc6 = '';

  bool isDataUploading_field14img = false;
  FFUploadedFile uploadedLocalFile_field14img =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_field14img = '';

  bool isDataUploading_image1 = false;
  FFUploadedFile uploadedLocalFile_image1 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_image1 = '';

  bool isDataUploading_uploadData000 = false;
  FFUploadedFile uploadedLocalFile_uploadData000 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData000 = '';

  bool isDataUploading_imagewhi = false;
  FFUploadedFile uploadedLocalFile_imagewhi =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imagewhi = '';

  bool isDataUploading_imgE = false;
  FFUploadedFile uploadedLocalFile_imgE =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imgE = '';

  bool isDataUploading_imgQiuwj = false;
  FFUploadedFile uploadedLocalFile_imgQiuwj =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imgQiuwj = '';

  // Models for zServiceOfferings dynamic component.
  late FlutterFlowDynamicModels<ZServiceOfferingsModel> zServiceOfferingsModels;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? form;

  @override
  void initState(BuildContext context) {
    titleTextControllerValidator = _titleTextControllerValidator;
    descriptionTextControllerValidator = _descriptionTextControllerValidator;
    zServiceOfferingsModels =
        FlutterFlowDynamicModels(() => ZServiceOfferingsModel());
  }

  @override
  void dispose() {
    titleFocusNode?.dispose();
    titleTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    zServiceOfferingsModels.dispose();
  }
}
