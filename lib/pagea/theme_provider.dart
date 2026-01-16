import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// StateProvider สำหรับจัดการ ThemeMode (Light/Dark/System)
// เริ่มต้นด้วย ThemeMode.light
final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);