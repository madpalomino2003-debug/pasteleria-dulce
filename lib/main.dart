import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'screens/home_screen.dart';
import 'services/app_store.dart';

const purple = Color(0xFF5E3A7E);
const lavender = Color(0xFFF4EEFA);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) databaseFactory = databaseFactoryFfiWeb; // SQLite en Chrome
  appStore.load();
  runApp(MaterialApp(
    title: 'DULCÉ Pastelería',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: purple).copyWith(primary: purple, surface: Colors.white),
      scaffoldBackgroundColor: Colors.white,
    ),
    home: const HomeScreen(),
  ));
}