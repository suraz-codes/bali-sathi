import 'dart:io';

// Checks a tomato photo for disease.
// Currently returns a fake demo result after a 2-second wait.
// Replace the body later with the real offline model (and online API if needed).
Future<String> checkDisease(File photo) async {
  await Future<void>.delayed(const Duration(seconds: 2));
  return 'Early Blight (Demo)';
}
