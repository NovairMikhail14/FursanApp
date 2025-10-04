import 'package:intl/intl.dart';

class DFormatter {
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date);
  }

static String formatPhoneNumber(String phoneNumber, {bool isInternational = false}) {
  if (isInternational) {
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < 3) return phoneNumber;

    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    final formatted = StringBuffer()..write('($countryCode)');

    for (int i = 0; i < digitsOnly.length;) {
      int groupLength = (i == 0 && countryCode == '+1') ? 3 : 2;
      int end = (i + groupLength).clamp(0, digitsOnly.length);
      formatted.write(digitsOnly.substring(i, end));
      if (end < digitsOnly.length) formatted.write(' ');
      i = end;
    }
    return formatted.toString();
  } else {
    return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
  }
}

  static String? formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount);
  }
}