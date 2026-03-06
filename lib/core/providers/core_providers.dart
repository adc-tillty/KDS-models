import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Emits the current DateTime every second.
final tickerProvider = StreamProvider<DateTime>((ref) {
  return Stream.periodic(
    const Duration(seconds: 1),
    (_) => DateTime.now(),
  );
});

/// Placeholder for the current restaurant identifier.
final restaurantIdProvider = Provider<String>((ref) {
  return 'default-restaurant';
});
