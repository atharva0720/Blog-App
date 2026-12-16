import 'package:blog_app/core/theme/theme.dart';
import 'package:blog_app/features/auth/presentation/pages/login.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  final supabase= Supabase.initialize(url: "https://zuddnqeimuhseekmshcv.supabase.co");
   runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blog App ',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkThemeMode,
      // home:  SignUpPage(),
      home: Login(),
    );
  }
}

