import 'package:ahmed_abdelfattah/core/theme/app_text_styles.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

/// Completes when the app's fonts are ready, so the page never paints with
/// fallback fonts and then reflows. Replaces a fixed two-second delay.
/// Gives up after a few seconds (for example offline) and shows the page
/// with whatever fonts are available.
final appReadyProvider = FutureProvider<void>((ref) async {
  try {
    await GoogleFonts.pendingFonts(
      AppTextStyles.allVariants,
    ).timeout(const Duration(seconds: 4));
  } on Object {
    // Fonts are a nicety; the page must still open.
  }
});
