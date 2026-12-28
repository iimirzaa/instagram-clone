import 'package:flutter/material.dart';

/// Raw dark palette. Only `app_colors.dart` may import this file.
abstract final class AppColorsDark {
const AppColorsDark._();

static const brandPrimary = Color(0xFF0095F6);
static const brandPrimaryLight = Color(0xFF4DB5FF);
static const brandSecondaryLight = Color(0xFF70C9FF);

static const background = Color(0xFF000000);
static const surface = Color(0xFF121212);
static const surfaceVariant = Color(0xFF262626);
static const border = Color(0xFF363636);

static const grey50 = Color(0xFFF5F5F5);
static const grey100 = Color(0xFFEFEFEF);
static const grey300 = Color(0xFFB0B0B0);
static const grey400 = Color(0xFFA8A8A8);
static const grey500 = Color(0xFF737373);
static const grey600 = Color(0xFF555555);
static const grey900 = Color(0xFF121212);

static const green = Color(0xFF58C322);
static const amber = Color(0xFFFFB74D);
static const red = Color(0xFFED4956);
static const blue = Color(0xFF0095F6);

static const transparent = Color(0x00000000);
static const scrim = Color(0xB3000000);
static const shadow = Color(0x66000000);
}
