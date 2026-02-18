import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin2help2/home_page/login_form.dart';
import 'package:pin2help2/home_page/otp_screen.dart';
import 'package:pin2help2/home_page/reset_password.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});
  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  bool changebutton = false;

  //String? get reportId => null;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              height: size * 0.55,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                child: Image.asset(
                  'assets/image/img.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.only(top: size * 0.50),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome pin2 help!\nPlease login to continue',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 60),

                  const LogInForm(),
                  const SizedBox(height: 15),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ResetPasswordScreen(),
                        ),
                      );
                    },

                    child: Text(
                      'Forgot password?',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // LOGIN WITHOUT AUTH
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        if (changebutton) return;

                        if (LogInForm.formKey.currentState!.validate()) {
                          setState(() => changebutton = true);

                          //  TEMPORARILY DISABLED EMAIL LOGIN
                          /*
    try {
      final email = LogInForm.emailController.text.trim();

      await FirebaseAuth.instance.sendSignInLinkToEmail(
        email: email,
        actionCodeSettings: ActionCodeSettings(
          url: 'https://pin2help.firebaseapp.com',
          handleCodeInApp: true,
          androidPackageName: 'com.example.pin2help2',
          androidInstallApp: true,
          androidMinimumVersion: '1',
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verification link sent. Check your email.'),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
    */

                          // DIRECT OTP SCREEN
                          await Future.delayed(const Duration(milliseconds: 500));

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const OtpScreen(),
                            ),
                          );

                          setState(() => changebutton = false);
                        }
                      },



                      child: AnimatedContainer(
                        duration: const Duration(seconds: 1),
                        width: changebutton ? 0 : 150,
                        height: 40,
                        alignment: Alignment.center,
                        child: changebutton
                            ? const Icon(Icons.done,
                            color: Colors.white)
                            : const Text(
                          "Log in",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                          ),
                        ),

                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(
                              changebutton ? 50 : 15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}