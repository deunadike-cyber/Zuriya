import 'package:collection/collection.dart';

enum BookingStatus {
  all,
  booked,
  ongoing,
  completed,
  cancelled,
}

enum UserRole {
  provider,
  customer,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (BookingStatus):
      return BookingStatus.values.deserialize(value) as T?;
    case (UserRole):
      return UserRole.values.deserialize(value) as T?;
    default:
      return null;
  }
}
