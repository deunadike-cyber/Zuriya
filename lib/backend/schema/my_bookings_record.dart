import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MyBookingsRecord extends FirestoreRecord {
  MyBookingsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "service" field.
  DocumentReference? _service;
  DocumentReference? get service => _service;
  bool hasService() => _service != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "booking_date" field.
  DateTime? _bookingDate;
  DateTime? get bookingDate => _bookingDate;
  bool hasBookingDate() => _bookingDate != null;

  // "completed" field.
  bool? _completed;
  bool get completed => _completed ?? false;
  bool hasCompleted() => _completed != null;

  // "total_paid" field.
  double? _totalPaid;
  double get totalPaid => _totalPaid ?? 0.0;
  bool hasTotalPaid() => _totalPaid != null;

  // "reviewed" field.
  bool? _reviewed;
  bool get reviewed => _reviewed ?? false;
  bool hasReviewed() => _reviewed != null;

  // "rooms" field.
  List<String>? _rooms;
  List<String> get rooms => _rooms ?? const [];
  bool hasRooms() => _rooms != null;

  // "booking_number" field.
  int? _bookingNumber;
  int get bookingNumber => _bookingNumber ?? 0;
  bool hasBookingNumber() => _bookingNumber != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "discount" field.
  double? _discount;
  double get discount => _discount ?? 0.0;
  bool hasDiscount() => _discount != null;

  // "start_time" field.
  DateTime? _startTime;
  DateTime? get startTime => _startTime;
  bool hasStartTime() => _startTime != null;

  // "address" field.
  AddressStruct? _address;
  AddressStruct get address => _address ?? AddressStruct();
  bool hasAddress() => _address != null;

  // "transaction" field.
  TransactionStruct? _transaction;
  TransactionStruct get transaction => _transaction ?? TransactionStruct();
  bool hasTransaction() => _transaction != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "working_hours" field.
  int? _workingHours;
  int get workingHours => _workingHours ?? 0;
  bool hasWorkingHours() => _workingHours != null;

  // "status" field.
  BookingStatus? _status;
  BookingStatus? get status => _status;
  bool hasStatus() => _status != null;

  // "clientName" field.
  String? _clientName;
  String get clientName => _clientName ?? '';
  bool hasClientName() => _clientName != null;

  // "serviceTitle" field.
  String? _serviceTitle;
  String get serviceTitle => _serviceTitle ?? '';
  bool hasServiceTitle() => _serviceTitle != null;

  // "scheduleDate" field.
  DateTime? _scheduleDate;
  DateTime? get scheduleDate => _scheduleDate;
  bool hasScheduleDate() => _scheduleDate != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "durationText" field.
  String? _durationText;
  String get durationText => _durationText ?? '';
  bool hasDurationText() => _durationText != null;

  // "bookingServiceIMG" field.
  String? _bookingServiceIMG;
  String get bookingServiceIMG => _bookingServiceIMG ?? '';
  bool hasBookingServiceIMG() => _bookingServiceIMG != null;

  // "BookingNotes" field.
  String? _bookingNotes;
  String get bookingNotes => _bookingNotes ?? '';
  bool hasBookingNotes() => _bookingNotes != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "bookingAddress" field.
  AddressStruct? _bookingAddress;
  AddressStruct get bookingAddress => _bookingAddress ?? AddressStruct();
  bool hasBookingAddress() => _bookingAddress != null;

  // "serviceOfferings" field.
  List<DocumentReference>? _serviceOfferings;
  List<DocumentReference> get serviceOfferings => _serviceOfferings ?? const [];
  bool hasServiceOfferings() => _serviceOfferings != null;

  // "serviceBooked" field.
  List<OfferingsBookedStruct>? _serviceBooked;
  List<OfferingsBookedStruct> get serviceBooked => _serviceBooked ?? const [];
  bool hasServiceBooked() => _serviceBooked != null;

  // "BookingLocation" field.
  AddressStruct? _bookingLocation;
  AddressStruct get bookingLocation => _bookingLocation ?? AddressStruct();
  bool hasBookingLocation() => _bookingLocation != null;

  // "start_date" field.
  DateTime? _startDate;
  DateTime? get startDate => _startDate;
  bool hasStartDate() => _startDate != null;

  // "categoryBooked" field.
  String? _categoryBooked;
  String get categoryBooked => _categoryBooked ?? '';
  bool hasCategoryBooked() => _categoryBooked != null;

  // "service_name" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  bool hasServiceName() => _serviceName != null;

  // "draft" field.
  bool? _draft;
  bool get draft => _draft ?? false;
  bool hasDraft() => _draft != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _service = snapshotData['service'] as DocumentReference?;
    _user = snapshotData['user'] as DocumentReference?;
    _bookingDate = snapshotData['booking_date'] as DateTime?;
    _completed = snapshotData['completed'] as bool?;
    _totalPaid = castToType<double>(snapshotData['total_paid']);
    _reviewed = snapshotData['reviewed'] as bool?;
    _rooms = getDataList(snapshotData['rooms']);
    _bookingNumber = castToType<int>(snapshotData['booking_number']);
    _id = snapshotData['id'] as String?;
    _discount = castToType<double>(snapshotData['discount']);
    _startTime = snapshotData['start_time'] as DateTime?;
    _address = snapshotData['address'] is AddressStruct
        ? snapshotData['address']
        : AddressStruct.maybeFromMap(snapshotData['address']);
    _transaction = snapshotData['transaction'] is TransactionStruct
        ? snapshotData['transaction']
        : TransactionStruct.maybeFromMap(snapshotData['transaction']);
    _phoneNumber = snapshotData['phone_number'] as String?;
    _workingHours = castToType<int>(snapshotData['working_hours']);
    _status = snapshotData['status'] is BookingStatus
        ? snapshotData['status']
        : deserializeEnum<BookingStatus>(snapshotData['status']);
    _clientName = snapshotData['clientName'] as String?;
    _serviceTitle = snapshotData['serviceTitle'] as String?;
    _scheduleDate = snapshotData['scheduleDate'] as DateTime?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _durationText = snapshotData['durationText'] as String?;
    _bookingServiceIMG = snapshotData['bookingServiceIMG'] as String?;
    _bookingNotes = snapshotData['BookingNotes'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _bookingAddress = snapshotData['bookingAddress'] is AddressStruct
        ? snapshotData['bookingAddress']
        : AddressStruct.maybeFromMap(snapshotData['bookingAddress']);
    _serviceOfferings = getDataList(snapshotData['serviceOfferings']);
    _serviceBooked = getStructList(
      snapshotData['serviceBooked'],
      OfferingsBookedStruct.fromMap,
    );
    _bookingLocation = snapshotData['BookingLocation'] is AddressStruct
        ? snapshotData['BookingLocation']
        : AddressStruct.maybeFromMap(snapshotData['BookingLocation']);
    _startDate = snapshotData['start_date'] as DateTime?;
    _categoryBooked = snapshotData['categoryBooked'] as String?;
    _serviceName = snapshotData['service_name'] as String?;
    _draft = snapshotData['draft'] as bool?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('my_bookings')
          : FirebaseFirestore.instance.collectionGroup('my_bookings');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('my_bookings').doc(id);

  static Stream<MyBookingsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MyBookingsRecord.fromSnapshot(s));

  static Future<MyBookingsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MyBookingsRecord.fromSnapshot(s));

  static MyBookingsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MyBookingsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MyBookingsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MyBookingsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MyBookingsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MyBookingsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMyBookingsRecordData({
  DocumentReference? service,
  DocumentReference? user,
  DateTime? bookingDate,
  bool? completed,
  double? totalPaid,
  bool? reviewed,
  int? bookingNumber,
  String? id,
  double? discount,
  DateTime? startTime,
  AddressStruct? address,
  TransactionStruct? transaction,
  String? phoneNumber,
  int? workingHours,
  BookingStatus? status,
  String? clientName,
  String? serviceTitle,
  DateTime? scheduleDate,
  DateTime? createdAt,
  String? durationText,
  String? bookingServiceIMG,
  String? bookingNotes,
  double? price,
  AddressStruct? bookingAddress,
  AddressStruct? bookingLocation,
  DateTime? startDate,
  String? categoryBooked,
  String? serviceName,
  bool? draft,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'service': service,
      'user': user,
      'booking_date': bookingDate,
      'completed': completed,
      'total_paid': totalPaid,
      'reviewed': reviewed,
      'booking_number': bookingNumber,
      'id': id,
      'discount': discount,
      'start_time': startTime,
      'address': AddressStruct().toMap(),
      'transaction': TransactionStruct().toMap(),
      'phone_number': phoneNumber,
      'working_hours': workingHours,
      'status': status,
      'clientName': clientName,
      'serviceTitle': serviceTitle,
      'scheduleDate': scheduleDate,
      'createdAt': createdAt,
      'durationText': durationText,
      'bookingServiceIMG': bookingServiceIMG,
      'BookingNotes': bookingNotes,
      'price': price,
      'bookingAddress': AddressStruct().toMap(),
      'BookingLocation': AddressStruct().toMap(),
      'start_date': startDate,
      'categoryBooked': categoryBooked,
      'service_name': serviceName,
      'draft': draft,
    }.withoutNulls,
  );

  // Handle nested data for "address" field.
  addAddressStructData(firestoreData, address, 'address');

  // Handle nested data for "transaction" field.
  addTransactionStructData(firestoreData, transaction, 'transaction');

  // Handle nested data for "bookingAddress" field.
  addAddressStructData(firestoreData, bookingAddress, 'bookingAddress');

  // Handle nested data for "BookingLocation" field.
  addAddressStructData(firestoreData, bookingLocation, 'BookingLocation');

  return firestoreData;
}

class MyBookingsRecordDocumentEquality implements Equality<MyBookingsRecord> {
  const MyBookingsRecordDocumentEquality();

  @override
  bool equals(MyBookingsRecord? e1, MyBookingsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.service == e2?.service &&
        e1?.user == e2?.user &&
        e1?.bookingDate == e2?.bookingDate &&
        e1?.completed == e2?.completed &&
        e1?.totalPaid == e2?.totalPaid &&
        e1?.reviewed == e2?.reviewed &&
        listEquality.equals(e1?.rooms, e2?.rooms) &&
        e1?.bookingNumber == e2?.bookingNumber &&
        e1?.id == e2?.id &&
        e1?.discount == e2?.discount &&
        e1?.startTime == e2?.startTime &&
        e1?.address == e2?.address &&
        e1?.transaction == e2?.transaction &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.workingHours == e2?.workingHours &&
        e1?.status == e2?.status &&
        e1?.clientName == e2?.clientName &&
        e1?.serviceTitle == e2?.serviceTitle &&
        e1?.scheduleDate == e2?.scheduleDate &&
        e1?.createdAt == e2?.createdAt &&
        e1?.durationText == e2?.durationText &&
        e1?.bookingServiceIMG == e2?.bookingServiceIMG &&
        e1?.bookingNotes == e2?.bookingNotes &&
        e1?.price == e2?.price &&
        e1?.bookingAddress == e2?.bookingAddress &&
        listEquality.equals(e1?.serviceOfferings, e2?.serviceOfferings) &&
        listEquality.equals(e1?.serviceBooked, e2?.serviceBooked) &&
        e1?.bookingLocation == e2?.bookingLocation &&
        e1?.startDate == e2?.startDate &&
        e1?.categoryBooked == e2?.categoryBooked &&
        e1?.serviceName == e2?.serviceName &&
        e1?.draft == e2?.draft;
  }

  @override
  int hash(MyBookingsRecord? e) => const ListEquality().hash([
        e?.service,
        e?.user,
        e?.bookingDate,
        e?.completed,
        e?.totalPaid,
        e?.reviewed,
        e?.rooms,
        e?.bookingNumber,
        e?.id,
        e?.discount,
        e?.startTime,
        e?.address,
        e?.transaction,
        e?.phoneNumber,
        e?.workingHours,
        e?.status,
        e?.clientName,
        e?.serviceTitle,
        e?.scheduleDate,
        e?.createdAt,
        e?.durationText,
        e?.bookingServiceIMG,
        e?.bookingNotes,
        e?.price,
        e?.bookingAddress,
        e?.serviceOfferings,
        e?.serviceBooked,
        e?.bookingLocation,
        e?.startDate,
        e?.categoryBooked,
        e?.serviceName,
        e?.draft
      ]);

  @override
  bool isValidKey(Object? o) => o is MyBookingsRecord;
}
