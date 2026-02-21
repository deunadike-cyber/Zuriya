import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServiceOfferingsRecord extends FirestoreRecord {
  ServiceOfferingsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "service_category" field.
  String? _serviceCategory;
  String get serviceCategory => _serviceCategory ?? '';
  bool hasServiceCategory() => _serviceCategory != null;

  // "service_name" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  bool hasServiceName() => _serviceName != null;

  // "duration_mins" field.
  String? _durationMins;
  String get durationMins => _durationMins ?? '';
  bool hasDurationMins() => _durationMins != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _serviceCategory = snapshotData['service_category'] as String?;
    _serviceName = snapshotData['service_name'] as String?;
    _durationMins = snapshotData['duration_mins'] as String?;
    _price = castToType<double>(snapshotData['price']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('service_offerings')
          : FirebaseFirestore.instance.collectionGroup('service_offerings');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('service_offerings').doc(id);

  static Stream<ServiceOfferingsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServiceOfferingsRecord.fromSnapshot(s));

  static Future<ServiceOfferingsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ServiceOfferingsRecord.fromSnapshot(s));

  static ServiceOfferingsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServiceOfferingsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServiceOfferingsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServiceOfferingsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServiceOfferingsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServiceOfferingsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createServiceOfferingsRecordData({
  String? serviceCategory,
  String? serviceName,
  String? durationMins,
  double? price,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'service_category': serviceCategory,
      'service_name': serviceName,
      'duration_mins': durationMins,
      'price': price,
    }.withoutNulls,
  );

  return firestoreData;
}

class ServiceOfferingsRecordDocumentEquality
    implements Equality<ServiceOfferingsRecord> {
  const ServiceOfferingsRecordDocumentEquality();

  @override
  bool equals(ServiceOfferingsRecord? e1, ServiceOfferingsRecord? e2) {
    return e1?.serviceCategory == e2?.serviceCategory &&
        e1?.serviceName == e2?.serviceName &&
        e1?.durationMins == e2?.durationMins &&
        e1?.price == e2?.price;
  }

  @override
  int hash(ServiceOfferingsRecord? e) => const ListEquality()
      .hash([e?.serviceCategory, e?.serviceName, e?.durationMins, e?.price]);

  @override
  bool isValidKey(Object? o) => o is ServiceOfferingsRecord;
}
