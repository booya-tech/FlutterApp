import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/data/constants.dart';
import 'package:flutter_app/service/auth_service.dart';
import 'package:lottie/lottie.dart';

class RegisterPage extends StatefulWidget {
  RegisterPage({Key? key}) : super(key: key);

  @override
  RegisterPageState createState() => RegisterPageState();
}

class RegisterPageState extends State<RegisterPage> {
  TextEditingController controllerEmail = TextEditingController();
  TextEditingController controllerPassword = TextEditingController();
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
  }

  void onRegisterPressed() async {
    try {
      await authService.value.createAccount(
        email: controllerEmail.text,
        password: controllerPassword.text,
      );
      popPage();
    } on FirebaseAuthException catch (error) {
      setState(() {
        errorMessage = error.message ?? 'There is an error';
      });
    }
  }

  void popPage() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  Text('Register', style: KTextStyle.authTitleStyle),
                  SizedBox(height: 20.0),
                  Lottie.asset('assets/lotties/login.json', height: 300.0),

                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      hintText: 'Enter your email',
                      alignLabelWithHint: true,
                    ),
                    controller: controllerEmail,
                    onEditingComplete: () {
                      setState(() {});
                    },
                  ),
                  SizedBox(height: 20.0),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      hintText: 'Enter your password',
                    ),
                    controller: controllerPassword,
                    onEditingComplete: () {
                      setState(() {});
                    },
                  ),
                  SizedBox(height: 20.0),
                  Text(errorMessage, style: KTextStyle.errorMessageStyle),
                ],
              ),
            ),
            SafeArea(
              child: FilledButton(
                onPressed: () {
                  onRegisterPressed();
                },
                style: FilledButton.styleFrom(
                  minimumSize: Size(double.infinity, 50.0),
                ),
                child: Text('Register', style: KTextStyle.buttonTitleStyle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
