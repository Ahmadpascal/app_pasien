import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/pasien_list_page.dart';
import 'services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final token = await AuthService.getToken();
  runApp(MyApp(token: token));
}

class MyApp extends StatelessWidget {
  final String? token;
  const MyApp({super.key, this.token});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: token == null ? const LoginView() : PasienListPage(token: token!),
    );
  }
}
