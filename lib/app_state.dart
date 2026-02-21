import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_selectedLang') != null) {
        try {
          final serializedData =
              await secureStorage.getString('ff_selectedLang') ?? '{}';
          _selectedLang =
              LangDataStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    await _safeInitAsync(() async {
      _darkMode = await secureStorage.getBool('ff_darkMode') ?? _darkMode;
    });
    await _safeInitAsync(() async {
      _faceID = await secureStorage.getBool('ff_faceID') ?? _faceID;
    });
    await _safeInitAsync(() async {
      _touchID = await secureStorage.getBool('ff_touchID') ?? _touchID;
    });
    await _safeInitAsync(() async {
      _rememberMe = await secureStorage.getBool('ff_rememberMe') ?? _rememberMe;
    });
    await _safeInitAsync(() async {
      _googleAuthenticator =
          await secureStorage.getBool('ff_googleAuthenticator') ??
              _googleAuthenticator;
    });
    await _safeInitAsync(() async {
      _notificationsSound =
          await secureStorage.getBool('ff_notificationsSound') ??
              _notificationsSound;
    });
    await _safeInitAsync(() async {
      _notificationsVibration =
          await secureStorage.getBool('ff_notificationsVibration') ??
              _notificationsVibration;
    });
    await _safeInitAsync(() async {
      _startHour = await secureStorage.getInt('ff_startHour') ?? _startHour;
    });
    await _safeInitAsync(() async {
      _startMin = await secureStorage.getInt('ff_startMin') ?? _startMin;
    });
    await _safeInitAsync(() async {
      _endHour = await secureStorage.getInt('ff_endHour') ?? _endHour;
    });
    await _safeInitAsync(() async {
      _endMin = await secureStorage.getInt('ff_endMin') ?? _endMin;
    });
    await _safeInitAsync(() async {
      _location = await secureStorage.getBool('ff_location') ?? _location;
    });
    await _safeInitAsync(() async {
      _cameraPhotos =
          await secureStorage.getBool('ff_cameraPhotos') ?? _cameraPhotos;
    });
    await _safeInitAsync(() async {
      _microphone = await secureStorage.getBool('ff_microphone') ?? _microphone;
    });
    await _safeInitAsync(() async {
      _storageAccess =
          await secureStorage.getBool('ff_storageAccess') ?? _storageAccess;
    });
    await _safeInitAsync(() async {
      _clearCache = await secureStorage.getBool('ff_clearCache') ?? _clearCache;
    });
    await _safeInitAsync(() async {
      _defaultBrowser =
          await secureStorage.getInt('ff_defaultBrowser') ?? _defaultBrowser;
    });
    await _safeInitAsync(() async {
      _smsAuthenticator = await secureStorage.getBool('ff_smsAuthenticator') ??
          _smsAuthenticator;
    });
    await _safeInitAsync(() async {
      _bookingUpdates =
          await secureStorage.getBool('ff_bookingUpdates') ?? _bookingUpdates;
    });
    await _safeInitAsync(() async {
      _serviceProvider =
          await secureStorage.getBool('ff_serviceProvider') ?? _serviceProvider;
    });
    await _safeInitAsync(() async {
      _jobCompletion =
          await secureStorage.getBool('ff_jobCompletion') ?? _jobCompletion;
    });
    await _safeInitAsync(() async {
      _paymentNot = await secureStorage.getBool('ff_paymentNot') ?? _paymentNot;
    });
    await _safeInitAsync(() async {
      _invoiceReceipts =
          await secureStorage.getBool('ff_invoiceReceipts') ?? _invoiceReceipts;
    });
    await _safeInitAsync(() async {
      _reviewRequests =
          await secureStorage.getBool('ff_reviewRequests') ?? _reviewRequests;
    });
    await _safeInitAsync(() async {
      _reviewResponses =
          await secureStorage.getBool('ff_reviewResponses') ?? _reviewResponses;
    });
    await _safeInitAsync(() async {
      _promotions = await secureStorage.getBool('ff_promotions') ?? _promotions;
    });
    await _safeInitAsync(() async {
      _exclusiveDeals =
          await secureStorage.getBool('ff_exclusiveDeals') ?? _exclusiveDeals;
    });
    await _safeInitAsync(() async {
      _securityAlerts =
          await secureStorage.getBool('ff_securityAlerts') ?? _securityAlerts;
    });
    await _safeInitAsync(() async {
      _appUpdates = await secureStorage.getBool('ff_appUpdates') ?? _appUpdates;
    });
    await _safeInitAsync(() async {
      _favorite = (await secureStorage.getStringList('ff_favorite'))
              ?.map((path) => path.ref)
              .toList() ??
          _favorite;
    });
    await _safeInitAsync(() async {
      _PaymentMethod =
          (await secureStorage.getString('ff_PaymentMethod'))?.ref ??
              _PaymentMethod;
    });
    await _safeInitAsync(() async {
      _selelctedPayment =
          await secureStorage.getString('ff_selelctedPayment') ??
              _selelctedPayment;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  List<LangDataStruct> _langList = [
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"English\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fgreat_britain.png?alt=media&token=4065decd-2928-4f87-ba81-6dabdd17dde1\",\"langCode\":\"en\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"Français\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Ffrance.png?alt=media&token=bd059836-7859-43a7-9600-0a0b7855ae80\",\"langCode\":\"fr\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"Deutsch\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fgermany.png?alt=media&token=4708d606-97dd-4146-8f99-e73fa6c73ed9\",\"langCode\":\"de\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"Italiano\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fitaly.png?alt=media&token=684ff3e6-b796-40ba-9e42-0fd5f9cc35b6\",\"langCode\":\"it\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"Español\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fspain.png?alt=media&token=18099b94-886f-4fc3-9694-52ad67ecd515\",\"langCode\":\"es\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"Português\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fportugal.png?alt=media&token=b0334855-d95f-4b79-943f-d2e27ae3edba\",\"langCode\":\"pt\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"Русский\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Frussia.png?alt=media&token=b8b096d3-6560-4f5e-ba19-ec49edf9a911\",\"langCode\":\"ru\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"Türkçe\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fturkey.png?alt=media&token=aa5df5a6-7056-46ce-a74d-7bc4d6558b02\",\"langCode\":\"tr\"}')),
    LangDataStruct.fromSerializableMap(jsonDecode(
        '{\"language\":\"عربي\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fsaudi_arabia.png?alt=media&token=9ba1c3d7-2c59-490f-8991-99eb6d84f477\",\"langCode\":\"ar\"}'))
  ];
  List<LangDataStruct> get langList => _langList;
  set langList(List<LangDataStruct> value) {
    _langList = value;
  }

  void addToLangList(LangDataStruct value) {
    langList.add(value);
  }

  void removeFromLangList(LangDataStruct value) {
    langList.remove(value);
  }

  void removeAtIndexFromLangList(int index) {
    langList.removeAt(index);
  }

  void updateLangListAtIndex(
    int index,
    LangDataStruct Function(LangDataStruct) updateFn,
  ) {
    langList[index] = updateFn(_langList[index]);
  }

  void insertAtIndexInLangList(int index, LangDataStruct value) {
    langList.insert(index, value);
  }

  LangDataStruct _selectedLang = LangDataStruct.fromSerializableMap(jsonDecode(
      '{\"language\":\"English\",\"flag\":\"https://firebasestorage.googleapis.com/v0/b/infocus-1903c.firebasestorage.app/o/flags%2Fgreat_britain.png?alt=media&token=4065decd-2928-4f87-ba81-6dabdd17dde1\",\"langCode\":\"en\"}'));
  LangDataStruct get selectedLang => _selectedLang;
  set selectedLang(LangDataStruct value) {
    _selectedLang = value;
    secureStorage.setString('ff_selectedLang', value.serialize());
  }

  void deleteSelectedLang() {
    secureStorage.delete(key: 'ff_selectedLang');
  }

  void updateSelectedLangStruct(Function(LangDataStruct) updateFn) {
    updateFn(_selectedLang);
    secureStorage.setString('ff_selectedLang', _selectedLang.serialize());
  }

  String _Gender = '';
  String get Gender => _Gender;
  set Gender(String value) {
    _Gender = value;
  }

  String _rebuildPage = '';
  String get rebuildPage => _rebuildPage;
  set rebuildPage(String value) {
    _rebuildPage = value;
  }

  bool _darkMode = false;
  bool get darkMode => _darkMode;
  set darkMode(bool value) {
    _darkMode = value;
    secureStorage.setBool('ff_darkMode', value);
  }

  void deleteDarkMode() {
    secureStorage.delete(key: 'ff_darkMode');
  }

  int _sortBy = 0;
  int get sortBy => _sortBy;
  set sortBy(int value) {
    _sortBy = value;
  }

  List<String> _serviceAspects = [];
  List<String> get serviceAspects => _serviceAspects;
  set serviceAspects(List<String> value) {
    _serviceAspects = value;
  }

  void addToServiceAspects(String value) {
    serviceAspects.add(value);
  }

  void removeFromServiceAspects(String value) {
    serviceAspects.remove(value);
  }

  void removeAtIndexFromServiceAspects(int index) {
    serviceAspects.removeAt(index);
  }

  void updateServiceAspectsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    serviceAspects[index] = updateFn(_serviceAspects[index]);
  }

  void insertAtIndexInServiceAspects(int index, String value) {
    serviceAspects.insert(index, value);
  }

  List<DocumentReference> _selectedNotificationa = [];
  List<DocumentReference> get selectedNotificationa => _selectedNotificationa;
  set selectedNotificationa(List<DocumentReference> value) {
    _selectedNotificationa = value;
  }

  void addToSelectedNotificationa(DocumentReference value) {
    selectedNotificationa.add(value);
  }

  void removeFromSelectedNotificationa(DocumentReference value) {
    selectedNotificationa.remove(value);
  }

  void removeAtIndexFromSelectedNotificationa(int index) {
    selectedNotificationa.removeAt(index);
  }

  void updateSelectedNotificationaAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    selectedNotificationa[index] = updateFn(_selectedNotificationa[index]);
  }

  void insertAtIndexInSelectedNotificationa(
      int index, DocumentReference value) {
    selectedNotificationa.insert(index, value);
  }

  bool _allNotifications = false;
  bool get allNotifications => _allNotifications;
  set allNotifications(bool value) {
    _allNotifications = value;
  }

  bool _faceID = false;
  bool get faceID => _faceID;
  set faceID(bool value) {
    _faceID = value;
    secureStorage.setBool('ff_faceID', value);
  }

  void deleteFaceID() {
    secureStorage.delete(key: 'ff_faceID');
  }

  bool _touchID = false;
  bool get touchID => _touchID;
  set touchID(bool value) {
    _touchID = value;
    secureStorage.setBool('ff_touchID', value);
  }

  void deleteTouchID() {
    secureStorage.delete(key: 'ff_touchID');
  }

  bool _rememberMe = false;
  bool get rememberMe => _rememberMe;
  set rememberMe(bool value) {
    _rememberMe = value;
    secureStorage.setBool('ff_rememberMe', value);
  }

  void deleteRememberMe() {
    secureStorage.delete(key: 'ff_rememberMe');
  }

  bool _googleAuthenticator = false;
  bool get googleAuthenticator => _googleAuthenticator;
  set googleAuthenticator(bool value) {
    _googleAuthenticator = value;
    secureStorage.setBool('ff_googleAuthenticator', value);
  }

  void deleteGoogleAuthenticator() {
    secureStorage.delete(key: 'ff_googleAuthenticator');
  }

  bool _notificationsSound = true;
  bool get notificationsSound => _notificationsSound;
  set notificationsSound(bool value) {
    _notificationsSound = value;
    secureStorage.setBool('ff_notificationsSound', value);
  }

  void deleteNotificationsSound() {
    secureStorage.delete(key: 'ff_notificationsSound');
  }

  bool _notificationsVibration = true;
  bool get notificationsVibration => _notificationsVibration;
  set notificationsVibration(bool value) {
    _notificationsVibration = value;
    secureStorage.setBool('ff_notificationsVibration', value);
  }

  void deleteNotificationsVibration() {
    secureStorage.delete(key: 'ff_notificationsVibration');
  }

  int _startHour = 0;
  int get startHour => _startHour;
  set startHour(int value) {
    _startHour = value;
    secureStorage.setInt('ff_startHour', value);
  }

  void deleteStartHour() {
    secureStorage.delete(key: 'ff_startHour');
  }

  int _startMin = 0;
  int get startMin => _startMin;
  set startMin(int value) {
    _startMin = value;
    secureStorage.setInt('ff_startMin', value);
  }

  void deleteStartMin() {
    secureStorage.delete(key: 'ff_startMin');
  }

  int _endHour = 0;
  int get endHour => _endHour;
  set endHour(int value) {
    _endHour = value;
    secureStorage.setInt('ff_endHour', value);
  }

  void deleteEndHour() {
    secureStorage.delete(key: 'ff_endHour');
  }

  int _endMin = 0;
  int get endMin => _endMin;
  set endMin(int value) {
    _endMin = value;
    secureStorage.setInt('ff_endMin', value);
  }

  void deleteEndMin() {
    secureStorage.delete(key: 'ff_endMin');
  }

  bool _location = true;
  bool get location => _location;
  set location(bool value) {
    _location = value;
    secureStorage.setBool('ff_location', value);
  }

  void deleteLocation() {
    secureStorage.delete(key: 'ff_location');
  }

  bool _cameraPhotos = true;
  bool get cameraPhotos => _cameraPhotos;
  set cameraPhotos(bool value) {
    _cameraPhotos = value;
    secureStorage.setBool('ff_cameraPhotos', value);
  }

  void deleteCameraPhotos() {
    secureStorage.delete(key: 'ff_cameraPhotos');
  }

  bool _microphone = false;
  bool get microphone => _microphone;
  set microphone(bool value) {
    _microphone = value;
    secureStorage.setBool('ff_microphone', value);
  }

  void deleteMicrophone() {
    secureStorage.delete(key: 'ff_microphone');
  }

  bool _storageAccess = true;
  bool get storageAccess => _storageAccess;
  set storageAccess(bool value) {
    _storageAccess = value;
    secureStorage.setBool('ff_storageAccess', value);
  }

  void deleteStorageAccess() {
    secureStorage.delete(key: 'ff_storageAccess');
  }

  bool _clearCache = true;
  bool get clearCache => _clearCache;
  set clearCache(bool value) {
    _clearCache = value;
    secureStorage.setBool('ff_clearCache', value);
  }

  void deleteClearCache() {
    secureStorage.delete(key: 'ff_clearCache');
  }

  int _defaultBrowser = 0;
  int get defaultBrowser => _defaultBrowser;
  set defaultBrowser(int value) {
    _defaultBrowser = value;
    secureStorage.setInt('ff_defaultBrowser', value);
  }

  void deleteDefaultBrowser() {
    secureStorage.delete(key: 'ff_defaultBrowser');
  }

  String _feedbackType = '';
  String get feedbackType => _feedbackType;
  set feedbackType(String value) {
    _feedbackType = value;
  }

  bool _smsAuthenticator = false;
  bool get smsAuthenticator => _smsAuthenticator;
  set smsAuthenticator(bool value) {
    _smsAuthenticator = value;
    secureStorage.setBool('ff_smsAuthenticator', value);
  }

  void deleteSmsAuthenticator() {
    secureStorage.delete(key: 'ff_smsAuthenticator');
  }

  bool _bookingUpdates = true;
  bool get bookingUpdates => _bookingUpdates;
  set bookingUpdates(bool value) {
    _bookingUpdates = value;
    secureStorage.setBool('ff_bookingUpdates', value);
  }

  void deleteBookingUpdates() {
    secureStorage.delete(key: 'ff_bookingUpdates');
  }

  bool _serviceProvider = false;
  bool get serviceProvider => _serviceProvider;
  set serviceProvider(bool value) {
    _serviceProvider = value;
    secureStorage.setBool('ff_serviceProvider', value);
  }

  void deleteServiceProvider() {
    secureStorage.delete(key: 'ff_serviceProvider');
  }

  bool _jobCompletion = false;
  bool get jobCompletion => _jobCompletion;
  set jobCompletion(bool value) {
    _jobCompletion = value;
    secureStorage.setBool('ff_jobCompletion', value);
  }

  void deleteJobCompletion() {
    secureStorage.delete(key: 'ff_jobCompletion');
  }

  bool _paymentNot = true;
  bool get paymentNot => _paymentNot;
  set paymentNot(bool value) {
    _paymentNot = value;
    secureStorage.setBool('ff_paymentNot', value);
  }

  void deletePaymentNot() {
    secureStorage.delete(key: 'ff_paymentNot');
  }

  bool _invoiceReceipts = true;
  bool get invoiceReceipts => _invoiceReceipts;
  set invoiceReceipts(bool value) {
    _invoiceReceipts = value;
    secureStorage.setBool('ff_invoiceReceipts', value);
  }

  void deleteInvoiceReceipts() {
    secureStorage.delete(key: 'ff_invoiceReceipts');
  }

  bool _reviewRequests = true;
  bool get reviewRequests => _reviewRequests;
  set reviewRequests(bool value) {
    _reviewRequests = value;
    secureStorage.setBool('ff_reviewRequests', value);
  }

  void deleteReviewRequests() {
    secureStorage.delete(key: 'ff_reviewRequests');
  }

  bool _reviewResponses = true;
  bool get reviewResponses => _reviewResponses;
  set reviewResponses(bool value) {
    _reviewResponses = value;
    secureStorage.setBool('ff_reviewResponses', value);
  }

  void deleteReviewResponses() {
    secureStorage.delete(key: 'ff_reviewResponses');
  }

  bool _promotions = false;
  bool get promotions => _promotions;
  set promotions(bool value) {
    _promotions = value;
    secureStorage.setBool('ff_promotions', value);
  }

  void deletePromotions() {
    secureStorage.delete(key: 'ff_promotions');
  }

  bool _exclusiveDeals = false;
  bool get exclusiveDeals => _exclusiveDeals;
  set exclusiveDeals(bool value) {
    _exclusiveDeals = value;
    secureStorage.setBool('ff_exclusiveDeals', value);
  }

  void deleteExclusiveDeals() {
    secureStorage.delete(key: 'ff_exclusiveDeals');
  }

  bool _securityAlerts = true;
  bool get securityAlerts => _securityAlerts;
  set securityAlerts(bool value) {
    _securityAlerts = value;
    secureStorage.setBool('ff_securityAlerts', value);
  }

  void deleteSecurityAlerts() {
    secureStorage.delete(key: 'ff_securityAlerts');
  }

  bool _appUpdates = false;
  bool get appUpdates => _appUpdates;
  set appUpdates(bool value) {
    _appUpdates = value;
    secureStorage.setBool('ff_appUpdates', value);
  }

  void deleteAppUpdates() {
    secureStorage.delete(key: 'ff_appUpdates');
  }

  bool _forgotPassword = false;
  bool get forgotPassword => _forgotPassword;
  set forgotPassword(bool value) {
    _forgotPassword = value;
  }

  LatLng? _filterPlace1 = LatLng(40.7127753, -74.0059728);
  LatLng? get filterPlace1 => _filterPlace1;
  set filterPlace1(LatLng? value) {
    _filterPlace1 = value;
  }

  LatLng? _filterPlace2 = LatLng(40.7127753, -74.0059728);
  LatLng? get filterPlace2 => _filterPlace2;
  set filterPlace2(LatLng? value) {
    _filterPlace2 = value;
  }

  double _Within = 0.0;
  double get Within => _Within;
  set Within(double value) {
    _Within = value;
  }

  List<DocumentReference> _favorite = [];
  List<DocumentReference> get favorite => _favorite;
  set favorite(List<DocumentReference> value) {
    _favorite = value;
    secureStorage.setStringList(
        'ff_favorite', value.map((x) => x.path).toList());
  }

  void deleteFavorite() {
    secureStorage.delete(key: 'ff_favorite');
  }

  void addToFavorite(DocumentReference value) {
    favorite.add(value);
    secureStorage.setStringList(
        'ff_favorite', _favorite.map((x) => x.path).toList());
  }

  void removeFromFavorite(DocumentReference value) {
    favorite.remove(value);
    secureStorage.setStringList(
        'ff_favorite', _favorite.map((x) => x.path).toList());
  }

  void removeAtIndexFromFavorite(int index) {
    favorite.removeAt(index);
    secureStorage.setStringList(
        'ff_favorite', _favorite.map((x) => x.path).toList());
  }

  void updateFavoriteAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    favorite[index] = updateFn(_favorite[index]);
    secureStorage.setStringList(
        'ff_favorite', _favorite.map((x) => x.path).toList());
  }

  void insertAtIndexInFavorite(int index, DocumentReference value) {
    favorite.insert(index, value);
    secureStorage.setStringList(
        'ff_favorite', _favorite.map((x) => x.path).toList());
  }

  List<String> _roomsQuantity = [];
  List<String> get roomsQuantity => _roomsQuantity;
  set roomsQuantity(List<String> value) {
    _roomsQuantity = value;
  }

  void addToRoomsQuantity(String value) {
    roomsQuantity.add(value);
  }

  void removeFromRoomsQuantity(String value) {
    roomsQuantity.remove(value);
  }

  void removeAtIndexFromRoomsQuantity(int index) {
    roomsQuantity.removeAt(index);
  }

  void updateRoomsQuantityAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    roomsQuantity[index] = updateFn(_roomsQuantity[index]);
  }

  void insertAtIndexInRoomsQuantity(int index, String value) {
    roomsQuantity.insert(index, value);
  }

  double _promoCode = 1.0;
  double get promoCode => _promoCode;
  set promoCode(double value) {
    _promoCode = value;
  }

  DocumentReference? _selectedService =
      FirebaseFirestore.instance.doc('/services/123');
  DocumentReference? get selectedService => _selectedService;
  set selectedService(DocumentReference? value) {
    _selectedService = value;
  }

  int _workingHours = 0;
  int get workingHours => _workingHours;
  set workingHours(int value) {
    _workingHours = value;
  }

  DateTime? _bookingStartDate =
      DateTime.fromMillisecondsSinceEpoch(1740918960000);
  DateTime? get bookingStartDate => _bookingStartDate;
  set bookingStartDate(DateTime? value) {
    _bookingStartDate = value;
  }

  double _serviceTotalPrice = 0.0;
  double get serviceTotalPrice => _serviceTotalPrice;
  set serviceTotalPrice(double value) {
    _serviceTotalPrice = value;
  }

  String _selectedOptions = '';
  String get selectedOptions => _selectedOptions;
  set selectedOptions(String value) {
    _selectedOptions = value;
  }

  DocumentReference? _PaymentMethod =
      FirebaseFirestore.instance.doc('/payment_methods/123');
  DocumentReference? get PaymentMethod => _PaymentMethod;
  set PaymentMethod(DocumentReference? value) {
    _PaymentMethod = value;
    value != null
        ? secureStorage.setString('ff_PaymentMethod', value.path)
        : secureStorage.remove('ff_PaymentMethod');
  }

  void deletePaymentMethod() {
    secureStorage.delete(key: 'ff_PaymentMethod');
  }

  double _PriceByStart = 0.0;
  double get PriceByStart => _PriceByStart;
  set PriceByStart(double value) {
    _PriceByStart = value;
  }

  double _PriceByEnd = 500.0;
  double get PriceByEnd => _PriceByEnd;
  set PriceByEnd(double value) {
    _PriceByEnd = value;
  }

  double _RatingsBy = 0.0;
  double get RatingsBy => _RatingsBy;
  set RatingsBy(double value) {
    _RatingsBy = value;
  }

  List<String> _selectedCategories = [];
  List<String> get selectedCategories => _selectedCategories;
  set selectedCategories(List<String> value) {
    _selectedCategories = value;
  }

  void addToSelectedCategories(String value) {
    selectedCategories.add(value);
  }

  void removeFromSelectedCategories(String value) {
    selectedCategories.remove(value);
  }

  void removeAtIndexFromSelectedCategories(int index) {
    selectedCategories.removeAt(index);
  }

  void updateSelectedCategoriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    selectedCategories[index] = updateFn(_selectedCategories[index]);
  }

  void insertAtIndexInSelectedCategories(int index, String value) {
    selectedCategories.insert(index, value);
  }

  AvailableTimeStruct _availableTime = AvailableTimeStruct();
  AvailableTimeStruct get availableTime => _availableTime;
  set availableTime(AvailableTimeStruct value) {
    _availableTime = value;
  }

  void updateAvailableTimeStruct(Function(AvailableTimeStruct) updateFn) {
    updateFn(_availableTime);
  }

  AvailableTimeStruct _newAvailableTime = AvailableTimeStruct();
  AvailableTimeStruct get newAvailableTime => _newAvailableTime;
  set newAvailableTime(AvailableTimeStruct value) {
    _newAvailableTime = value;
  }

  void updateNewAvailableTimeStruct(Function(AvailableTimeStruct) updateFn) {
    updateFn(_newAvailableTime);
  }

  bool _updateApp = false;
  bool get updateApp => _updateApp;
  set updateApp(bool value) {
    _updateApp = value;
  }

  int _NavBar = 0;
  int get NavBar => _NavBar;
  set NavBar(int value) {
    _NavBar = value;
  }

  String _serviceHeadline = '';
  String get serviceHeadline => _serviceHeadline;
  set serviceHeadline(String value) {
    _serviceHeadline = value;
  }

  String _serviceDescription = '';
  String get serviceDescription => _serviceDescription;
  set serviceDescription(String value) {
    _serviceDescription = value;
  }

  String _serviceCover = '';
  String get serviceCover => _serviceCover;
  set serviceCover(String value) {
    _serviceCover = value;
  }

  List<AvailableTimeStruct> _serviceAvailableTime = [];
  List<AvailableTimeStruct> get serviceAvailableTime => _serviceAvailableTime;
  set serviceAvailableTime(List<AvailableTimeStruct> value) {
    _serviceAvailableTime = value;
  }

  void addToServiceAvailableTime(AvailableTimeStruct value) {
    serviceAvailableTime.add(value);
  }

  void removeFromServiceAvailableTime(AvailableTimeStruct value) {
    serviceAvailableTime.remove(value);
  }

  void removeAtIndexFromServiceAvailableTime(int index) {
    serviceAvailableTime.removeAt(index);
  }

  void updateServiceAvailableTimeAtIndex(
    int index,
    AvailableTimeStruct Function(AvailableTimeStruct) updateFn,
  ) {
    serviceAvailableTime[index] = updateFn(_serviceAvailableTime[index]);
  }

  void insertAtIndexInServiceAvailableTime(
      int index, AvailableTimeStruct value) {
    serviceAvailableTime.insert(index, value);
  }

  List<DateTime> _serviceAvailableDay = [];
  List<DateTime> get serviceAvailableDay => _serviceAvailableDay;
  set serviceAvailableDay(List<DateTime> value) {
    _serviceAvailableDay = value;
  }

  void addToServiceAvailableDay(DateTime value) {
    serviceAvailableDay.add(value);
  }

  void removeFromServiceAvailableDay(DateTime value) {
    serviceAvailableDay.remove(value);
  }

  void removeAtIndexFromServiceAvailableDay(int index) {
    serviceAvailableDay.removeAt(index);
  }

  void updateServiceAvailableDayAtIndex(
    int index,
    DateTime Function(DateTime) updateFn,
  ) {
    serviceAvailableDay[index] = updateFn(_serviceAvailableDay[index]);
  }

  void insertAtIndexInServiceAvailableDay(int index, DateTime value) {
    serviceAvailableDay.insert(index, value);
  }

  List<String> _servicePortfolio = [];
  List<String> get servicePortfolio => _servicePortfolio;
  set servicePortfolio(List<String> value) {
    _servicePortfolio = value;
  }

  void addToServicePortfolio(String value) {
    servicePortfolio.add(value);
  }

  void removeFromServicePortfolio(String value) {
    servicePortfolio.remove(value);
  }

  void removeAtIndexFromServicePortfolio(int index) {
    servicePortfolio.removeAt(index);
  }

  void updateServicePortfolioAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    servicePortfolio[index] = updateFn(_servicePortfolio[index]);
  }

  void insertAtIndexInServicePortfolio(int index, String value) {
    servicePortfolio.insert(index, value);
  }

  double _serviceHourlyRate = 0.0;
  double get serviceHourlyRate => _serviceHourlyRate;
  set serviceHourlyRate(double value) {
    _serviceHourlyRate = value;
  }

  DocumentReference? _serviceCategory =
      FirebaseFirestore.instance.doc('/categories/111');
  DocumentReference? get serviceCategory => _serviceCategory;
  set serviceCategory(DocumentReference? value) {
    _serviceCategory = value;
  }

  ServicePaymentStruct _servicePayment = ServicePaymentStruct();
  ServicePaymentStruct get servicePayment => _servicePayment;
  set servicePayment(ServicePaymentStruct value) {
    _servicePayment = value;
  }

  void updateServicePaymentStruct(Function(ServicePaymentStruct) updateFn) {
    updateFn(_servicePayment);
  }

  DocumentReference? _servicCategory;
  DocumentReference? get servicCategory => _servicCategory;
  set servicCategory(DocumentReference? value) {
    _servicCategory = value;
  }

  String _selelctedPayment = '';
  String get selelctedPayment => _selelctedPayment;
  set selelctedPayment(String value) {
    _selelctedPayment = value;
    secureStorage.setString('ff_selelctedPayment', value);
  }

  void deleteSelelctedPayment() {
    secureStorage.delete(key: 'ff_selelctedPayment');
  }

  List<DocumentReference> _selelctedServiceRef = [];
  List<DocumentReference> get selelctedServiceRef => _selelctedServiceRef;
  set selelctedServiceRef(List<DocumentReference> value) {
    _selelctedServiceRef = value;
  }

  void addToSelelctedServiceRef(DocumentReference value) {
    selelctedServiceRef.add(value);
  }

  void removeFromSelelctedServiceRef(DocumentReference value) {
    selelctedServiceRef.remove(value);
  }

  void removeAtIndexFromSelelctedServiceRef(int index) {
    selelctedServiceRef.removeAt(index);
  }

  void updateSelelctedServiceRefAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    selelctedServiceRef[index] = updateFn(_selelctedServiceRef[index]);
  }

  void insertAtIndexInSelelctedServiceRef(int index, DocumentReference value) {
    selelctedServiceRef.insert(index, value);
  }

  List<OfferingsBookedStruct> _serviceBooked = [];
  List<OfferingsBookedStruct> get serviceBooked => _serviceBooked;
  set serviceBooked(List<OfferingsBookedStruct> value) {
    _serviceBooked = value;
  }

  void addToServiceBooked(OfferingsBookedStruct value) {
    serviceBooked.add(value);
  }

  void removeFromServiceBooked(OfferingsBookedStruct value) {
    serviceBooked.remove(value);
  }

  void removeAtIndexFromServiceBooked(int index) {
    serviceBooked.removeAt(index);
  }

  void updateServiceBookedAtIndex(
    int index,
    OfferingsBookedStruct Function(OfferingsBookedStruct) updateFn,
  ) {
    serviceBooked[index] = updateFn(_serviceBooked[index]);
  }

  void insertAtIndexInServiceBooked(int index, OfferingsBookedStruct value) {
    serviceBooked.insert(index, value);
  }

  String _role = '';
  String get role => _role;
  set role(String value) {
    _role = value;
  }

  AddressStruct _serviceAddressStudio = AddressStruct();
  AddressStruct get serviceAddressStudio => _serviceAddressStudio;
  set serviceAddressStudio(AddressStruct value) {
    _serviceAddressStudio = value;
  }

  void updateServiceAddressStudioStruct(Function(AddressStruct) updateFn) {
    updateFn(_serviceAddressStudio);
  }

  AddressStruct _serviceAddressHome = AddressStruct();
  AddressStruct get serviceAddressHome => _serviceAddressHome;
  set serviceAddressHome(AddressStruct value) {
    _serviceAddressHome = value;
  }

  void updateServiceAddressHomeStruct(Function(AddressStruct) updateFn) {
    updateFn(_serviceAddressHome);
  }

  AvailableTimeStruct _startTime = AvailableTimeStruct();
  AvailableTimeStruct get startTime => _startTime;
  set startTime(AvailableTimeStruct value) {
    _startTime = value;
  }

  void updateStartTimeStruct(Function(AvailableTimeStruct) updateFn) {
    updateFn(_startTime);
  }

  AvailableTimeStruct _startDate = AvailableTimeStruct();
  AvailableTimeStruct get startDate => _startDate;
  set startDate(AvailableTimeStruct value) {
    _startDate = value;
  }

  void updateStartDateStruct(Function(AvailableTimeStruct) updateFn) {
    updateFn(_startDate);
  }

  DateTime? _bookingDate;
  DateTime? get bookingDate => _bookingDate;
  set bookingDate(DateTime? value) {
    _bookingDate = value;
  }

  DateTime? _bookingTime;
  DateTime? get bookingTime => _bookingTime;
  set bookingTime(DateTime? value) {
    _bookingTime = value;
  }

  AddressStruct _bookingLocation = AddressStruct();
  AddressStruct get bookingLocation => _bookingLocation;
  set bookingLocation(AddressStruct value) {
    _bookingLocation = value;
  }

  void updateBookingLocationStruct(Function(AddressStruct) updateFn) {
    updateFn(_bookingLocation);
  }

  String _bookingNotes = '';
  String get bookingNotes => _bookingNotes;
  set bookingNotes(String value) {
    _bookingNotes = value;
  }

  String _NavbarP = '';
  String get NavbarP => _NavbarP;
  set NavbarP(String value) {
    _NavbarP = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
