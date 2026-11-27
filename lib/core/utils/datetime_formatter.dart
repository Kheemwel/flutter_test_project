import 'package:intl/intl.dart';

String formatDateTime(DateTime? dateTime) {
  if (dateTime == null) return '';
  return DateFormat('MMMM d, y h:mm a').format(dateTime.toLocal());
}
