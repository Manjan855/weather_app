// import 'package:flutter/material.dart';
// import 'package:weather_app/my_app.dart';

// void main() {
//   runApp(const MyApp());
// }


import 'package:flutter/material.dart';
import 'package:weather_app/my_app.dart';

import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const WeatherApp());
}
