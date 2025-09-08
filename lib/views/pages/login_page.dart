import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/service/auth_service.dart';
import 'package:flutter_app/data/constants.dart';
import 'package:flutter_app/views/widget_tree.dart';
import 'package:lottie/lottie.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController controllerEmail = TextEditingController(
    text: 'test1@gmail.com',
  );
  TextEditingController controllerPassword = TextEditingController(
    text: '123456',
  );

  String errorMessage = '';

  @override
  void initState() {
    // simlilar to viewDidLoad
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void onLoginPressed() async {
    try {
      await authService.value.signIn(
        email: controllerEmail.text,
        password: controllerPassword.text,
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) {
            return WidgetTree();
          },
        ),
        (route) => false,
      );
    } on FirebaseAuthException catch (error) {
      setState(() {
        errorMessage = error.message ?? 'There is an error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LayoutBuilder(
          builder: (context, BoxConstraints constraints) {
            return FractionallySizedBox(
              widthFactor: constraints.maxWidth > 500 ? 0.5 : 1.0,
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text('Login', style: KTextStyle.authTitleStyle),
                        SizedBox(height: 20.0),
                        Lottie.asset(
                          'assets/lotties/login.json',
                          height: 300.0,
                        ),
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Enter your email',   
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                          ),
                          controller: controllerEmail,
                          onEditingComplete: () => setState(() {}),
                        ),
                        SizedBox(height: 20.0),
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Enter your password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                          ),
                          controller: controllerPassword,
                          onEditingComplete: () => setState(() {}),
                        ),
                        SizedBox(height: 20.0),
                        Text(errorMessage, style: KTextStyle.errorMessageStyle),
                      ],
                    ),
                  ),
                  SafeArea(
                    child: FilledButton(
                      onPressed: () {
                        onLoginPressed();
                      },
                      style: FilledButton.styleFrom(
                        minimumSize: Size(double.infinity, 50.0),
                      ),
                      child: Text(widget.title),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
