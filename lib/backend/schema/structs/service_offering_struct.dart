// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ServiceOfferingStruct extends FFFirebaseStruct {
  ServiceOfferingStruct({
    String? categoryName,
    String? serviceName,
    double? price,
    String? durationMins,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _categoryName = categoryName,
        _serviceName = serviceName,
        _price = price,
        _durationMins = durationMins,
        super(firestoreUtilData);

  // "category_name" field.
  String? _categoryName;
  String get categoryName => _categoryName ?? '';
  set categoryName(String? val) => _categoryName = val;

  bool hasCategoryName() => _categoryName != null;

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

  // "duration_mins" field.
  String? _durationMins;
  String get durationMins => _durationMins ?? '';
  set durationMins(String? val) => _durationMins = val;

  bool hasDurationMins() => _durationMins != null;

  static ServiceOfferingStruct fromMap(Map<String, dynamic> data) =>
      ServiceOfferingStruct(
        categoryName: data['category_name'] as String?,
        serviceName: data['service_name'] as String?,
        price: castToType<double>(data['price']),
        durationMins: data['duration_mins'] as String?,
      );

  static ServiceOfferingStruct? maybeFromMap(dynamic data) => data is Map
      ? ServiceOfferingStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'category_name': _categoryName,
        'service_name': _serviceName,
        'price': _price,
        'duration_mins': _durationMins,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'category_name': serializeParam(
          _categoryName,
          ParamType.String,
        ),
        'service_name': serializeParam(
          _serviceName,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.double,
        ),
        'duration_mins': serializeParam(
          _durationMins,
          ParamType.String,
        ),
      }.withoutNulls;

  static ServiceOfferingStruct fromSerializableMap(Map<String, dynamic> data) =>
      ServiceOfferingStruct(
        categoryName: deserializeParam(
          data['category_name'],
          ParamType.String,
          false,
        ),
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
        durationMins: deserializeParam(
          data['duration_mins'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ServiceOfferingStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ServiceOfferingStruct &&
        categoryName == other.categoryName &&
        serviceName == other.serviceName &&
        price == other.price &&
        durationMins == other.durationMins;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([categoryName, serviceName, price, durationMins]);
}

ServiceOfferingStruct createServiceOfferingStruct({
  String? categoryName,
  String? serviceName,
  double? price,
  String? durationMins,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ServiceOfferingStruct(
      categoryName: categoryName,
      serviceName: serviceName,
      price: price,
      durationMins: durationMins,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ServiceOfferingStruct? updateServiceOfferingStruct(
  ServiceOfferingStruct? serviceOffering, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    serviceOffering
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addServiceOfferingStructData(
  Map<String, dynamic> firestoreData,
  ServiceOfferingStruct? serviceOffering,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (serviceOffering == null) {
    return;
  }
  if (serviceOffering.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && serviceOffering.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final serviceOfferingData =
      getServiceOfferingFirestoreData(serviceOffering, forFieldValue);
  final nestedData =
      serviceOfferingData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = serviceOffering.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getServiceOfferingFirestoreData(
  ServiceOfferingStruct? serviceOffering, [
  bool forFieldValue = false,
]) {
  if (serviceOffering == null) {
    return {};
  }
  final firestoreData = mapToFirestore(serviceOffering.toMap());

  // Add any Firestore field values
  serviceOffering.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getServiceOfferingListFirestoreData(
  List<ServiceOfferingStruct>? serviceOfferings,
) =>
    serviceOfferings
        ?.map((e) => getServiceOfferingFirestoreData(e, true))
        .toList() ??
    [];
