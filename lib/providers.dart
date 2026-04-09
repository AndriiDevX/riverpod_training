import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

final helloProvider = Provider<String>((ref) {
  return 'Hello from Riverpod';
});

