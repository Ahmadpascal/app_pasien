import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle kLoginTitleStyle(Size size) => GoogleFonts.ubuntu(
  fontSize: size.height * 0.060,
  fontWeight: FontWeight.bold,
);

TextStyle kLoginSubtitleStyle(Size size) =>
    GoogleFonts.ubuntu(fontSize: size.height * 0.030);

TextStyle kLoginTermsAndPrivacyStyle(Size size) =>
    GoogleFonts.ubuntu(fontSize: 15, color: Colors.grey, height: 1.5);

TextStyle kHaveAnAccountStyle(Size size) =>
    GoogleFonts.ubuntu(fontSize: size.height * 0.022, color: Colors.black);

TextStyle kLoginOrSignUpTextStyle(Size size) => GoogleFonts.ubuntu(
  fontSize: size.height * 0.022,
  fontWeight: FontWeight.w500,
  color: Colors.deepPurpleAccent,
);

TextStyle kTextFormFieldStyle() => const TextStyle(color: Colors.black);

const Color kPrimary = Color(0xFF0D47A1); // Biru tua
const Color kAccent = Color(0xFF42A5F5); // Biru muda
const Color kBg = Color(0xFFF5F7FA); // Abu terang
const Color kCard = Colors.white;
const Color kText = Color(0xFF263238);   // Dark grey

