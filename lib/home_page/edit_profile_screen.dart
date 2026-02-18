import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  final File? initialImage;
  final String initialName;
  final String initialEmail;

  const EditProfileScreen({super.key, this.initialImage,
    required this.initialName, required this.initialEmail,});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  File? _profileImage; // final saved image
  File? _tempImage; // temporary preview image
  String? _savedName;
  String? _tempName;

  String? _savedEmail;
  String? _tempEmail;

  final ImagePicker _picker = ImagePicker();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _profileImage = widget.initialImage;

    _savedName = widget.initialName;
    _tempName = widget.initialName;

    _savedEmail = widget.initialEmail;
    _tempEmail = widget.initialEmail;
  }

  Future<void> _pickImage() async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _tempImage = File(image.path); // preview only
      });
    }
  }

  bool isValidEmail(String email) {
    final RegExp emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',);
    return emailRegex.hasMatch(email);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Edit Profile',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          // DONE BUTTON (ONLY WHEN IMAGE SELECTED)
          if (_tempImage != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context, {
                    'image': _tempImage,
                  });
                },

                child: Text(
                  'Done',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    /// PROFILE IMAGE
                    Center(
                      child: GestureDetector(
                        onTap: _pickImage,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 55,
                              backgroundColor:
                              Colors.redAccent.withOpacity(.4),
                              backgroundImage: _tempImage != null
                                  ? FileImage(_tempImage!)
                                  : _profileImage != null
                                  ? FileImage(_profileImage!)
                                  : null,
                              child: (_profileImage == null &&
                                  _tempImage == null)
                                  ? const Icon(
                                Icons.person,
                                size: 55,
                                color: Colors.white,
                              )
                                  : null,
                            ),
                            Container(
                              height: 26,
                              width: 26,
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.white, width: 2),
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// NAME FIELD
                    TextFormField(
                      initialValue: _tempName,
                      onChanged: (value) {
                        setState(() {
                          _tempName = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Name is required';
                        }
                        if (value.length < 3) {
                          return 'Name must be at least 3 characters';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),

                        //RIGHT CORNER CHECK ICON
                        suffixIcon: (_tempName != _savedName)
                            ? IconButton(
                          icon: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                          onPressed: () {
                            if (_tempName == null || _tempName!.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Name is required')),
                              );
                              return;
                            }
                            if (_tempName!.trim().length < 3) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Name at least 3 characters')),
                              );
                              return;
                            }

                            setState(() {
                              _savedName = _tempName;
                            });

                            Navigator.pop(context, {
                              'image': _profileImage,
                              'name': _savedName,
                              'email': _savedEmail,
                            });
                          },

                        )
                            : null,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// EMAIL FIELD
                    TextFormField(
                      initialValue: _tempEmail,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) {
                        setState(() {
                          _tempEmail = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Email is required';
                        }
                        if (!isValidEmail(value)) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),

                        ///  RIGHT CORNER CHECK ICON (EMAIL)
                        suffixIcon: (_tempEmail != _savedEmail)
                            ? IconButton(
                          icon: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                          onPressed: () {
                            if (_tempEmail == null || _tempEmail!.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Email is required')),
                              );
                              return;
                            }

                            if (!isValidEmail(_tempEmail!.trim())) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Enter a valid email')),
                              );
                              return;
                            }
                            setState(() {
                              _savedEmail = _tempEmail;
                            });

                            Navigator.pop(context, {
                              'image': _profileImage,
                              'name': _savedName,
                              'email': _savedEmail,
                            });
                          },

                        )
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}