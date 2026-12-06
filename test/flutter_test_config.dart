import 'dart:async';

import 'package:google_fonts/google_fonts.dart';

/// Runs before every test file: no test may reach the network for fonts.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  await testMain();
}
