import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/login_page.dart';
import 'registerPage.dart';
class loginOrRegisterPage extends StatefulWidget {
  const loginOrRegisterPage({super.key});

  @override
  State<loginOrRegisterPage> createState() => _loginOrRegisterPageState();
}

class _loginOrRegisterPageState extends State<loginOrRegisterPage> {
  // intially show login page
  bool showLoginPage=true;
  //toggle between login and register page 
  void togglePages(){
    setState(() {
      showLoginPage=!showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if (showLoginPage){
      return LoginPage(onTap: togglePages,);
    }else {
      return Registerpage(onTap: togglePages);
    }
  }
}