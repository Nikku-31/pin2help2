import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin2help2/home_page/login_page.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {

  final emailController = TextEditingController();

  // ALL EMAIL VALIDATION (gmail, yahoo, outlook etc.)
  bool isValidEmail(String email) {
    final emailRegex =
    RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Setting',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            //  Update Email
            ListTile(
              title: Text("Update Email", style: GoogleFonts.poppins()),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text("Update Email"),
                    content: TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: "Enter email",
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          emailController.clear();
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize:15,
                          ),),
                      ),
                      TextButton(
                        onPressed: () {
                          String email =
                          emailController.text.trim();

                          if (email.isEmpty) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content:
                                Text("Email cannot be empty"),
                              ),
                            );
                          }
                          else if (!isValidEmail(email)) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content:
                                Text("Enter valid email"),
                              ),
                            );
                          }
                          else {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Email updated successfully"),
                              ),
                            );
                            emailController.clear();
                          }
                        },
                        child: const Text("Update",
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontSize:15,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const Divider(),
            //  Logout
            ListTile(
              title: Text("Logout",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                    color: Colors.redAccent),
              ),
              trailing: const Icon(Icons.logout, color: Colors.red),
              onTap: () {showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text("Logout",
                      style: TextStyle(
                        color: Colors.redAccent,
                      ),
                      ),
                    content: const Text(
                        "Are you sure you want to logout?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize:15,
                          ),),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const LogInScreen(),
                            ),
                                (route) => false,
                          );
                        },
                        child: const Text(
                          "Logout",
                          style:
                          TextStyle(
                              fontSize: 15,
                              color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
