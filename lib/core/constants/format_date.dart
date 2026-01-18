import 'package:intl/intl.dart';

String formatDate(String dateString) {
  try {
   
    final date = DateTime.parse(dateString);

    final formattedDate = DateFormat('MMMM dd, yyyy').format(date);

    return formattedDate;
  } catch (e) {
 
    return dateString;
  }
}
