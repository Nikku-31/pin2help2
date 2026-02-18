import 'package:flutter/material.dart';
import 'package:pin2help2/screens/map_report_combined.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pin2help2/home_page/login_form.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<TextEditingController> _controllers =
  List.generate(4, (_) => TextEditingController());

  final List<FocusNode> _focusNodes =
  List.generate(4, (_) => FocusNode());

  bool changeButton = false;

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String getOtp() {
    return _controllers.map((c) => c.text).join();
  }

  //  OTP FIRESTORE SAVE FUNCTION (YAHI ACTUAL SAVE HOGA)
  Future<void> saveOtpToFirestore(String otp) async {
    await FirebaseFirestore.instance.collection('login_otps').add({
      'email': LogInForm.emailController.text.trim(),
      'otp': otp,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Verify OTP',
          style: TextStyle(color: Colors.black),
        ),
      ),
      extendBodyBehindAppBar: true,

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

            //CONTENT
            Container(
              margin: EdgeInsets.only(top: size * 0.55),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  const Text(
                    'Enter 4 digit OTP',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      4,
                          (index) => SizedBox(
                        width: 50,
                        child: TextField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          textAlign: TextAlign.center,
                          decoration: const InputDecoration(
                            counterText: '',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty && index < 3) {
                              _focusNodes[index + 1].requestFocus();
                            }
                            if (value.isEmpty && index > 0) {
                              _focusNodes[index - 1].requestFocus();
                            }
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                  GestureDetector(
                    onTap: () async {
                      final otp = getOtp();
                      if (otp.length < 4) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                              Text('Please enter complete OTP')),
                        );
                        return;
                      }

                      setState(() => changeButton = true);

                      // TEMPORARY: FIREBASE OTP VERIFY OFF
                      /*
  try {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null && user.emailVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('OTP Verified Successfully')),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const MapReportCombinedScreen(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please verify OTP from your email'),
        ),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Verification failed: $e')),
    );
  }
  */

                      // OTP SAVE TO login_otps COLLECTION
                      await saveOtpToFirestore(otp);

                      //  DIRECT NAVIGATION (FAKE OTP FOR TESTING)
                      await Future.delayed(
                          const Duration(milliseconds: 400));

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const MapReportCombinedScreen(),
                        ),
                      );

                      setState(() => changeButton = false);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(seconds: 1),
                      width: changeButton ? 0 : 150,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(
                            changeButton ? 50 : 12),
                      ),
                      child: changeButton
                          ? const Icon(Icons.done,
                          color: Colors.white)
                          : const Text(
                        'Verify',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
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
