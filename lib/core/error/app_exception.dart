import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' show ClientException;
import 'package:supabase_flutter/supabase_flutter.dart';

class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;

  factory AppException.from(Object e) {


    debugPrint('AppException.from: $e');
    if (e is AppException) return e;

    debugPrint('Error: $e');

    if (e is PostgrestException) {
      switch (e.code) {
        case '23505':
          final msg = e.message;
          if (msg.contains('clients_name')) {
            return const AppException('Client name already exists.');
          }
          if (msg.contains('items_name')) {
            return const AppException('Item name already exists.');
          }
          if (msg.contains('units_name')) {
            return const AppException('Unit name already exists.');
          }
          if (msg.contains('companies_name')) {
            return const AppException('Company name already exists.');
          }

          final column = _duplicateColumn(e);
          if (column != null) {
            final label = _fieldLabels[column] ?? column;
            return AppException('$label already exists.');
          }
          return const AppException('This value already exists.');
        case '23503':
          return const AppException(
              'This record is linked to other data and cannot be changed or deleted.');
        case '23502':
          return const AppException('A required field is missing.');
        case '23514':
          if (e.message.contains('clients_phone_check')) {
            return const AppException(
              'Invalid phone number. It must start with 010, 011, 012, or 015 and contain exactly 11 digits.',
            );
          }
          return const AppException('One of the values is not valid.');
        case '22P02':
          return const AppException('Invalid value format.');
        case '22001':
          return const AppException('One of the values is too long.');
        case '22003':
          return const AppException('A number is out of the allowed range.');
        case '42501':
          return const AppException('You do not have permission to do this.');
        case 'PGRST116':
          return const AppException('Record not found.');



        case 'PGRST301':
          return const AppException('Your session has expired. Please log in again.');
        default:
          return const AppException('Database error. Please try again.');
      }
    }

    if (e is AuthException) {
      return const AppException('Authentication error. Please log in again.');
    }

    if (e is SocketException || e is ClientException) {
      return const AppException('No internet connection.');
    }

    if (e is TimeoutException) {
      return const AppException('The request took too long. Please try again.');
    }

    return const AppException('Something went wrong. Please try again.');
  }
  static String? _duplicateColumn(PostgrestException e) {
    final match = RegExp(r'Key \((.+?)\)=').firstMatch(e.details?.toString() ?? '');
    return match?.group(1);
  }

  static const Map<String, String> _fieldLabels = {
    'name': 'Name',
    'phone': 'Phone number',
    'item_code': 'Item code',
    'number': 'Number',
  };
}
