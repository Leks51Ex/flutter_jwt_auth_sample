import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:jwt_auth_flutter/di/service_locator.dart';
import 'package:jwt_auth_flutter/provider/auth_provider.dart';
import 'package:jwt_auth_flutter/server/mock_server.dart';
import 'package:jwt_auth_flutter/services/auth_service.dart';
import 'package:jwt_auth_flutter/viewmodels/login_viewmodel.dart';
import 'package:jwt_auth_flutter/views/home_page.dart';
import 'package:jwt_auth_flutter/views/login_view.dart';
import 'package:provider/provider.dart';

void main() async {
  final server = await startMockServer();

  setupLocator(baseUrl: 'http://localhost:${server.port}');
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(locator())),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginView(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
