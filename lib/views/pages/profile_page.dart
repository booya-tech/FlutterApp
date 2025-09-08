import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/service/auth_service.dart';
import 'package:flutter_app/data/notifiers.dart';
import 'package:flutter_app/views/pages/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  void onLogoutPressed() async {
    try {
      await authService.value.signOut();
    } on FirebaseAuthException catch (error) {
      print(error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50.0,
            backgroundImage: AssetImage('assets/images/profile.png'),
          ),
          ListTile(
            title: Text('Logout'),
            onTap: () {
              showDialog(context: context, builder: (context) {
                return AlertDialog.adaptive(
                  title: Text('Are you sure to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context); // Pop the alert dialog
                      },
                      child: Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        onLogoutPressed();
                        selectedPageNotifier.value = 0; // Reset selected page
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return WelcomePage();
                            },
                          ),
                        );
                      },
                      child: Text('Logout'),
                    ),
                  ],
                );
              },);
            },
          ),
        ],
      ),
    );
  }
}
