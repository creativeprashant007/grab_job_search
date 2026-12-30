import 'core/configs/environment.dart';
import 'package:flutter/material.dart';
import 'core/locator.dart';
import 'my_app.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppEnvironment.validate();
  await setupLocator();
  runApp(const MyApp());
}
