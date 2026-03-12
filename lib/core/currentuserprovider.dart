import 'package:flutter_riverpod/flutter_riverpod.dart';

final currentuser = Provider<String>((ref) {
  return "userA";
});
