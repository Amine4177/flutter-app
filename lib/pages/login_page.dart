import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/my_button.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:flutter_application_1/components/square_title.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;
  const LoginPage({super.key,required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  //text controllers
  final emailcontroller = TextEditingController();

  final passwordcontroller = TextEditingController();
  String? emailError;
String? passwordError;


  //Sign user in method
  void signUserIn() async {
  // Reset previous errors
  setState(() {
    emailError = null;
    passwordError = null;
  });

  // show loading
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(child: CircularProgressIndicator()),
  );

  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailcontroller.text.trim(),
      password: passwordcontroller.text.trim(),
    );

    if (!mounted) return;
    Navigator.pop(context);
  } on FirebaseAuthException catch (e) {
    if (!mounted) return;
    Navigator.pop(context);


    setState(() {
      if (e.code == 'user-not-found') {
        emailError = "Email incorrecte.";
      } else if (e.code == 'wrong-password') {
        passwordError = "Mot de passe incorrect.";
      }
    });
    showErrorMessage(e.code);
  }
  
}

void showErrorMessage(String message){
  showDialog(context: context, builder: (context) {
    return AlertDialog(
      title: Center(child: Text(message),),
    );
  },);
}

  /*void wrongEmailMessage(){
      showDialog(context: context, builder: (context) {
        return const AlertDialog(title: Text('Incorrect Email'),);
      },);
    }
    //void wrongPasswordMessage(){
      showDialog(context: context, builder: (context) {
        return const AlertDialog(title: Text('Incorrect Password'),);
      },);
    }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 50),
                //logo
                const Icon(Icons.lock, size: 100),
                const SizedBox(height: 50),
                //welcome back
                Text(
                  'welcome back you\'ve been missed!',
                  style: TextStyle(
                    color: Color.fromARGB(255, 83, 83, 83),
                    fontSize: 16,
                  ),
                ),
            
                const SizedBox(height: 25),
                //username textfield
                MyTextField(
              controller: emailcontroller,
              hintText: 'Email',
              obscureText: false,
            ),
            
            
            
                const SizedBox(height: 10),
                //password textfield
                MyTextField(
              controller: passwordcontroller,
              hintText: 'Password',
              obscureText: true,
            ),
            
            
                const SizedBox(height: 10),
                //forgot password ?
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forgot Password ?',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
            
                const SizedBox(height: 25),
                // SIGN IN BUTTON
                MyButton(onTap: signUserIn,text: 'Sign In',),
                const SizedBox(height: 50),
                //or continue with
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 0.5, color: Colors.grey[400]),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Or Continue With',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: 0.5, color: Colors.grey[400]),
                      ),
                    ],
                  ),
                ),
            
                
                const SizedBox(height: 25),
                //google + apple sign in buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //google
                    SquareTile(imagePath: 'lib/images/chrome.png'),
                    
            
                    //APPLE
                  ],
                ),
                const SizedBox(height: 25),
            
                //not a member? register now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                   
                      
                     Text(
                        'Not a Member',
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    
                    const SizedBox(width: 4),
                    
                    GestureDetector(
                      onTap: widget.onTap,
                      child: const Text(
                        'Register Now',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}