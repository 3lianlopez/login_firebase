import 'package:flutter/material.dart';
import 'package:login_firebase/home/views/home_screen.dart';
import 'package:login_firebase/security/login/screens/login_view.dart';

Map<String, WidgetBuilder> getAplicationRoutes() {
  return <String, WidgetBuilder>{
    '/': (context) => const LoginView(),
    'home': (context) => const HomeScreen(),
  };
}
