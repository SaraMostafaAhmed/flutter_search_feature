import 'package:flutter/material.dart';

import 'alex_app.dart';
import 'db/helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DbHelper.instance.getDbInstance();
  runApp(const AlexApp());
}