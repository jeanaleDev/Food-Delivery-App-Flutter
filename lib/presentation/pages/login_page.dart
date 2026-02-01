import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:projeto_fooddelivery/presentation/pages/home_page.dart';
import 'package:projeto_fooddelivery/presentation/pages/register_page.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_button.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_textfield.dart';

class LoginPage extends StatefulWidget {
  final void Function()? onTap;
  LoginPage({super.key, this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailCtrl = TextEditingController();

  final TextEditingController pwCtrl = TextEditingController();
  //login method
  void login() {
    /*

fill out authentication here...
  */

    //naviagte to home page
    Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            Lottie.asset(
              "assets/animations/Delivery.json",
              height: 180,
              repeat: true,
              fit: BoxFit.contain,
            ),
            // Icon(
            //   Icons.fastfood_rounded,
            //   size: 100,
            //   color: Theme.of(context).colorScheme.inversePrimary,
            // ),
            SizedBox(height: 20),
            Text(
              "Food Delivery App Flutter",
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            SizedBox(height: 25),
            MyTextfield(
              controller: emailCtrl,
              hintText: 'Email',
              obscureText: false,
            ),
            SizedBox(height: 12),
            MyTextfield(
              controller: pwCtrl,
              hintText: 'PassWord',
              obscureText: true,
            ),
            SizedBox(height: 12),
            MyButton(text: 'Sign In', onTap: login),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a member?",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
                SizedBox(width: 6),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => RegisterPage()),
                    );
                  },
                  child: Text(
                    "Register now!",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
