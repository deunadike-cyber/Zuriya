// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OfferingsBookedStruct extends FFFirebaseStruct {
  OfferingsBookedStruct({
    String? serviceName,
    double? price,
    String? duration,
    String? serviceCategory,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _serviceName = serviceName,
        _price = price,
        _duration = duration,
        _serviceCategory = serviceCategory,
        super(firestoreUtilData);

  // "service_name" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  set serviceName(String? val) => _serviceName = val;

  bool hasServiceName() => _serviceName != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  set price(double? val) => _price = val;

  void incrementPrice(double amount) => price = price + amount;

  bool hasPrice() => _price != null;

  // "duration" field.
  String? _duration;
  String get duration => _duration ?? '';
  set duration(String? val) => _duration = val;

  bool hasDuration() => _duration != null;

  // "service_category" field.
  String? _serviceCategory;
  String get serviceCategory => _serviceCategory ?? '';
  set serviceCategory(String? val) => _serviceCategory = val;

  bool hasServiceCategory() => _serviceCategory != null;

  static OfferingsBookedStruct fromMap(Map<String, dynamic> data) =>
      OfferingsBookedStruct(
        serviceName: data['service_name'] as String?,
        price: castToType<double>(data['price']),
        duration: data['duration'] as String?,
        serviceCategory: data['service_category'] as String?,
      );

  static OfferingsBookedStruct? maybeFromMap(dynamic data) => data is Map
      ? OfferingsBookedStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'service_name': _serviceName,
        'price': _price,
        'duration': _duration,
        'service_category': _serviceCategory,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'service_name': serializeParam(
          _serviceName,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.double,
        ),
        'duration': serializeParam(
          _duration,
          ParamType.String,
        ),
        'service_category': serializeParam(
          _serviceCategory,
          ParamType.String,
        ),
      }.withoutNulls;

  static OfferingsBookedStruct fromSerializableMap(Map<String, dynamic> data) =>
      OfferingsBookedStruct(
        serviceName: deserializeParam(
          data['service_name'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.double,
          false,
        ),
        duration: deserializeParam(
          data['duration'],
          ParamType.String,
          false,
        ),
        serviceCategory: deserializeParam(
          data['service_category'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'OfferingsBookedStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OfferingsBookedStruct &&
        serviceName == other.serviceName &&
        price == other.price &&
        duration == other.duration &&
        serviceCategory == other.serviceCategory;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([serviceName, price, duration, serviceCategory]);
}

OfferingsBookedStruct createOfferingsBookedStruct({
  String? serviceName,
  double? price,
  String? duration,
  String? serviceCategory,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OfferingsBookedStruct(
      serviceName: serviceName,
      price: price,
      duration: duration,
      serviceCategory: serviceCategory,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

OfferingsBookedStruct? updateOfferingsBookedStruct(
  OfferingsBookedStruct? offeringsBooked, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    offeringsBooked
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOfferingsBookedStructData(
  Map<String, dynamic> firestoreData,
  OfferingsBookedStruct? offeringsBooked,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (offeringsBooked == null) {
    return;
  }
  if (offeringsBooked.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && offeringsBooked.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final offeringsBookedData =
      getOfferingsBookedFirestoreData(offeringsBooked, forFieldValue);
  final nestedData =
      offeringsBookedData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = offeringsBooked.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOfferingsBookedFirestoreData(
  OfferingsBookedStruct? offeringsBooked, [
  bool forFieldValue = false,
]) {
  if (offeringsBooked == null) {
    return {};
  }
  final firestoreData = mapToFirestore(offeringsBooked.toMap());

  // Add any Firestore field values
  offeringsBooked.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOfferingsBookedListFirestoreData(
  List<OfferingsBookedStruct>? offeringsBookeds,
) =>
    offeringsBookeds
        ?.map((e) => getOfferingsBookedFirestoreData(e, true))
        .toList() ??
    [];
