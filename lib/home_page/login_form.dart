import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LogInForm extends StatefulWidget {
  const LogInForm({super.key});

  static final GlobalKey<FormState> formKey =
  GlobalKey<FormState>();

  // Email only (NO password, NO auth)
  static final TextEditingController emailController =
  TextEditingController();

  @override
  State<LogInForm> createState() => _LogInFormState();
}

class _LogInFormState extends State<LogInForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: LogInForm.formKey,
      child: Column(
        children: [
          TextFormField(
            controller: LogInForm.emailController,
            decoration: const InputDecoration(
              labelText: 'Your Email',
              labelStyle: TextStyle(fontSize: 15),
            ),
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Email is required';
              }

              final emailRegex =
              RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

              if (!emailRegex.hasMatch(value.trim())) {
                return 'Please enter valid email';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
