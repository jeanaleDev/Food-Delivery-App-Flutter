import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:projeto_fooddelivery/presentation/pages/login_page.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_button.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_textfield.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? onTap;

  const RegisterPage({super.key, this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController emailCtrl = TextEditingController();

  final TextEditingController pwCtrl = TextEditingController();
  final TextEditingController confirmPwCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              "assets/animations/Delivery.json",
              height: 180,
              repeat: true,
              fit: BoxFit.contain,
            ),
            // Icon(
            //   Icons.lock_open_rounded,
            //   size: 100,
            //   color: Theme.of(context).colorScheme.inversePrimary,
            // ),
            SizedBox(height: 25),
            Text(
              "Let's create an account for you",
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

            MyTextfield(
              controller: pwCtrl,
              hintText: 'Confir PassWord',
              obscureText: true,
            ),
            SizedBox(height: 12),
            MyButton(text: 'Sign Up', onTap: () {}),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
                SizedBox(width: 6),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  ),
                  child: Text(
                    "Login now!",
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
