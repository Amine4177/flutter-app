import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import  'homepage.dart';
import 'login_or_register_page.dart';
class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          //loged in
        if (snapshot.hasData){
          return Homepage();
        }else{
          //not loged in
          return loginOrRegisterPage();
          }
        }
      ),
    );
  }
}
