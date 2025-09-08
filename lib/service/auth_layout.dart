import 'package:flutter/material.dart';
import 'package:flutter_app/service/auth_service.dart';
import 'package:flutter_app/views/pages/app_loading_page.dart';
import 'package:flutter_app/views/pages/welcome_page.dart';
import 'package:flutter_app/views/widget_tree.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: authService, builder: (context, authService, child) {
      return StreamBuilder(stream: authService.authStateChanges, builder: (context, snapshot) {
        Widget widget;
        if (snapshot.connectionState == ConnectionState.waiting) {
          // show loading
          widget = AppLoadingPage();
        } else if (snapshot.hasData) {
          // show home
          widget = WidgetTree();
        } else {
          // show
          widget = WelcomePage();
        }
        return widget;
      },);
    },);
  }
}