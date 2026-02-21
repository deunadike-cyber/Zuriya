// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AvailableTimeStruct extends FFFirebaseStruct {
  AvailableTimeStruct({
    DateTime? startTime,
    List<DateTime>? bookedDates,
    DateTime? date,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _startTime = startTime,
        _bookedDates = bookedDates,
        _date = date,
        super(firestoreUtilData);

  // "start_time" field.
  DateTime? _startTime;
  DateTime? get startTime => _startTime;
  set startTime(DateTime? val) => _startTime = val;

  bool hasStartTime() => _startTime != null;

  // "bookedDates" field.
  List<DateTime>? _bookedDates;
  List<DateTime> get bookedDates => _bookedDates ?? const [];
  set bookedDates(List<DateTime>? val) => _bookedDates = val;

  void updateBookedDates(Function(List<DateTime>) updateFn) {
    updateFn(_bookedDates ??= []);
  }

  bool hasBookedDates() => _bookedDates != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  static AvailableTimeStruct fromMap(Map<String, dynamic> data) =>
      AvailableTimeStruct(
        startTime: data['start_time'] as DateTime?,
        bookedDates: getDataList(data['bookedDates']),
        date: data['date'] as DateTime?,
      );

  static AvailableTimeStruct? maybeFromMap(dynamic data) => data is Map
      ? AvailableTimeStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'start_time': _startTime,
        'bookedDates': _bookedDates,
        'date': _date,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'start_time': serializeParam(
          _startTime,
          ParamType.DateTime,
        ),
        'bookedDates': serializeParam(
          _bookedDates,
          ParamType.DateTime,
          isList: true,
        ),
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static AvailableTimeStruct fromSerializableMap(Map<String, dynamic> data) =>
      AvailableTimeStruct(
        startTime: deserializeParam(
          data['start_time'],
          ParamType.DateTime,
          false,
        ),
        bookedDates: deserializeParam<DateTime>(
          data['bookedDates'],
          ParamType.DateTime,
          true,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'AvailableTimeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is AvailableTimeStruct &&
        startTime == other.startTime &&
        listEquality.equals(bookedDates, other.bookedDates) &&
        date == other.date;
  }

  @override
  int get hashCode => const ListEquality().hash([startTime, bookedDates, date]);
}

AvailableTimeStruct createAvailableTimeStruct({
  DateTime? startTime,
  DateTime? date,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AvailableTimeStruct(
      startTime: startTime,
      date: date,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AvailableTimeStruct? updateAvailableTimeStruct(
  AvailableTimeStruct? availableTime, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    availableTime
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAvailableTimeStructData(
  Map<String, dynamic> firestoreData,
  AvailableTimeStruct? availableTime,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (availableTime == null) {
    return;
  }
  if (availableTime.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && availableTime.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final availableTimeData =
      getAvailableTimeFirestoreData(availableTime, forFieldValue);
  final nestedData =
      availableTimeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = availableTime.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAvailableTimeFirestoreData(
  AvailableTimeStruct? availableTime, [
  bool forFieldValue = false,
]) {
  if (availableTime == null) {
    return {};
  }
  final firestoreData = mapToFirestore(availableTime.toMap());

  // Add any Firestore field values
  availableTime.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAvailableTimeListFirestoreData(
  List<AvailableTimeStruct>? availableTimes,
) =>
    availableTimes
        ?.map((e) => getAvailableTimeFirestoreData(e, true))
        .toList() ??
    [];
