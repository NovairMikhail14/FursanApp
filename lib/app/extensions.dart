extension NonNullString on String? {
  String orEmpty() => this ?? "";
}

extension NonNullInt on int? {
  int orZero() => this ?? 0;
}

extension NonNullNum on num? {
  num orZeroNum() => this ?? 0; // avoids conflict with int.orZero
}
extension NonNullDate on DateTime? {
  DateTime orDefaultDate() => this ?? DateTime(0); // year = 0
}

// extension NonNullList on List? {
//   List orEmptyList() {
//     if (this == null) {
//       return [];
//     } else {
//       return this!;
//     }
//   }
