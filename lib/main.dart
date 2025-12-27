import 'package:flutter/material.dart';
import 'package:pharma/featuers/Auth/pages/login_view.dart';
import 'package:pharma/featuers/Auth/pages/register_view.dart';
import 'package:pharma/featuers/home/pages/home_page.dart';
import 'package:pharma/featuers/pharmacies/pages/create_new_pharmacy.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://aqhirbziavfseldtkzsg.supabase.co',
    anonKey:
        ' eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFxaGlyYnppYXZmc2VsZHRrenNnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0MTE5ODksImV4cCI6MjA3Njk4Nzk4OX0.XM1OMdy-aZxoY0ZaI21NgSocaIIRv4J6yn1VbFeIH7U',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pharma App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login',
      routes: {
        '/login': (context) => HomePage(),
        '/register': (context) => RegisterView(),
      },
    );
  }
}
