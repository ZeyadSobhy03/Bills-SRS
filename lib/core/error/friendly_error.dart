import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

String friendlyError(Object e, {required String uniqueMsg}) {

  debugPrint('Error: $e');
  if (e is PostgrestException) {
    if (e.code == '23505') return uniqueMsg;                     // unique
    if (e.code == '23514') return 'Invalid value, check your inputs'; // check
    if (e.code == '23503') return 'This record is linked to other data';
  }
  return 'Something went wrong, try again';
}