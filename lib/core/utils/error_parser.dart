import 'package:dio/dio.dart';
import 'package:tentwentytask/core/utils/enums/error_message_enum.dart';

String parseApiError(Response<dynamic> response) {
  final data = response.data;

  // Ensure response data is a Map
  if (data is! Map<String, dynamic>) {
    return "Unexpected error occurred";
  }

  if (response.statusCode == 400) {
    return extractFirstError(data) ?? "Invalid input provided";
  }


  final code = data['ErrorCode'];
  if (code != null) {
    final match =
        ErrorMessage.values.where((e) => e.value == code).toList();

    if (match.isNotEmpty) {
      return match.first.text;
    }
  }

  return "Unexpected error occurred";
}

String? extractFirstError(Map<String, dynamic> errorData) {
  final errors = errorData['errors'];

  if (errors is Map<String, dynamic>) {
    for (final entry in errors.entries) {
      final messages = entry.value;

      if (messages is List && messages.isNotEmpty) {
        return messages.first.toString();
      }
    }
  }

  return null;
}
