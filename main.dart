import 'package:flutter/material.dart';
import 'screens/signup.dart';
import 'screens/home.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = Locale('fa');

  void changeLocale(Locale l) => setState(() => _locale = l);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بازارچه ایرانیان UK',
      locale: _locale,
      supportedLocales: [Locale('fa'), Locale('en')],
      home: SignUpPage(onLocaleChange: changeLocale),
      routes: {
        '/home': (_) => HomePage(),
      },
    );
  }
}
