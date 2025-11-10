// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ===================================================
// 🎨 COLOR PALETTE
// ===================================================
Color blueColor = const Color(0xFF2A3955);
Color yellowColor = const Color(0xFFF8B600);
Color blackColor = const Color(0xFF000000);
Color dangerColor = const Color(0xFFF42929);
Color successColor = const Color(0xFF28A745); // Mirip Bootstrap Success
Color infoColor = const Color(0xFF4287F5);    // Mirip Bootstrap Info
Color waitingColor = const Color(0xFFF9FB07);
Color greenColor = const Color(0xFF32CD32);
Color whiteColor = const Color(0xFFFFFFFF);
Color shadowColor = const Color(0xFF808080);
Color greyColor = const Color(0xFFC0C0C0);

// 🎴 Card Colors
Color cardRed = const Color(0xFFFFA7A7);
Color cardBlue = const Color(0xFF9495ED);
Color cardGreen = const Color(0xFF7EED6E);
Color cardYellow = const Color(0xFFF7DC6F);

// ===================================================
// 🔠 FONT WEIGHTS
// ===================================================
FontWeight medium = FontWeight.w400;
FontWeight bold = FontWeight.w500;
FontWeight extraBold = FontWeight.w600;

// ===================================================
// ✍️ TEXT STYLES
// ===================================================

// 🟦 Medium Text
TextStyle mediumText10 = GoogleFonts.poppins(
  fontSize: 10,
  fontWeight: medium,
);

TextStyle mediumText12 = GoogleFonts.poppins(
  fontSize: 12,
  fontWeight: medium,
);

TextStyle mediumText13 = GoogleFonts.poppins(
  fontSize: 13,
  fontWeight: medium,
);

TextStyle mediumText14 = GoogleFonts.poppins(
  fontSize: 14,
  fontWeight: medium,
);

TextStyle mediumText16 = GoogleFonts.poppins(
  fontSize: 16,
  fontWeight: medium,
);

TextStyle mediumText16White = GoogleFonts.poppins(
  fontSize: 16,
  fontWeight: medium,
  color: whiteColor,
);

TextStyle mediumText = GoogleFonts.poppins(
  fontSize: 14,
  fontWeight: bold,
  color: blueColor,
);

TextStyle mediumTextWhite = GoogleFonts.poppins(
  fontSize: 14,
  fontWeight: bold,
  color: whiteColor,
);

// 🟨 Large Text
TextStyle largeText = GoogleFonts.poppins(
  fontSize: 18,
  fontWeight: bold,
  color: blueColor,
);

TextStyle largeTextRed = GoogleFonts.poppins(
  fontSize: 18,
  fontWeight: bold,
  color: dangerColor,
);

TextStyle largeTextWhite = GoogleFonts.poppins(
  fontSize: 20,
  fontWeight: bold,
  color: whiteColor,
);

// 🌫️ Shadowed Text
TextStyle largeTextShadow = GoogleFonts.poppins(
  fontSize: 20,
  fontWeight: FontWeight.bold,
  color: blueColor,
  shadows: [
    Shadow(
      offset: const Offset(2.0, 2.0),
      blurRadius: 3.0,
      color: greyColor.withOpacity(0.5),
    ),
  ],
);

TextStyle mediumTextShadow = GoogleFonts.poppins(
  fontSize: 14,
  fontWeight: FontWeight.bold,
  color: blueColor,
  shadows: [
    Shadow(
      offset: const Offset(2.0, 2.0),
      blurRadius: 3.0,
      color: greyColor.withOpacity(0.5),
    ),
  ],
);

// 🧾 Extra Large Text
TextStyle extraLargeText = GoogleFonts.poppins(
  fontSize: 24,
  fontWeight: bold,
  color: whiteColor,
);

// 🗂️ Card Text
TextStyle extraCardText = GoogleFonts.poppins(
  fontSize: 24,
  fontWeight: bold,
);

TextStyle mediumCardText = GoogleFonts.poppins(
  fontSize: 18,
  fontWeight: bold,
);

TextStyle mediumCardTextBlue = GoogleFonts.poppins(
  fontSize: 18,
  fontWeight: bold,
  color: blueColor,
);

TextStyle mediumCardTextWhite = GoogleFonts.poppins(
  fontSize: 18,
  fontWeight: bold,
  color: whiteColor,
);
