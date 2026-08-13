import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const background = Color(0xFF0A0A0A);
  static const backgroundMid = Color(0xFF121212);
  static const glow = Color(0xFF2C2438);
  static const card = Color(0xFF1C1C1C);
  static const cardSoft = Color(0xFF222222);
  static const cardBorder = Color(0xFF2E2E2E);
  static const selectedBorder = Color(0xFFC6B4E3);

  static const textPrimary = Color(0xFFF7F4F0);
  static const textSecondary = Color(0xFFB9B6B2);
  static const textMuted = Color(0xFF8C8883);
  static const gold = Color(0xFFE6D7C3);
  static const lavender = Color(0xFFC6B4E3);
  static const lavenderDeep = Color(0xFFA28CC4);
  static const lavenderSoft = Color(0xFFD4C4EC);
  static const buttonText = Color(0xFF1A1520);
  static const iconMuted = Color(0xFF9A958F);

  static const practiceBg = Color(0xFFC8C5C1);
  static const practiceTitle = Color(0xFF1A1A1A);
  static const practiceSubtitle = Color(0xFF5C5A57);
  static const practiceCard = Color(0xFF1A1A1A);
  static const navBar = Color(0xFF1E1E1E);
  static const outlineButton = Color(0xFF3A3A3A);

  static const buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [lavenderSoft, lavenderDeep],
  );

  static const screenGlow = RadialGradient(
    center: Alignment(0, -0.15),
    radius: 1.15,
    colors: [glow, background],
    stops: [0.0, 1.0],
  );
}
