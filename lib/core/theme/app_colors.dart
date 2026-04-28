import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1976D2);
  static const Color neon = Color(0xFF1976D2);       // Blue accent (your neon)
  static const Color background = Colors.white;
  static const Color surface = Color(0xFFF5F7FA);
  static const Color textHeading = Color(0xFF1A1A2E);
  static const Color textBody = Color(0xFF555555);
  static const Color divider = Color(0xFFE8E8E8);
  static const Color grey = Color(0xFFF0F0F0);
  static const Color secondary = Color(0xFFE3F2FD);
  static const Color accent = Color(0xFF0D47A1);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1976D2), Color(0xFF1565C0)],
  );

  // Blob gradient colors (soft pastels for white bg)
  static const Color blobPink = Color(0xFFFFCDD2);
  static const Color blobTeal = Color(0xFFB2DFDB);
  static const Color blobPurple = Color(0xFFD1C4E9);
  static const Color blobOrange = Color(0xFFFFE0B2);
  static const Color blobBlue = Color(0xFFBBDEFB);

  static const Color available = Color(0xFF4CAF50);
  static const Color booked = Color(0xFFBDBDBD);
  static const Color selected = Color(0xFF0D47A1);
}
