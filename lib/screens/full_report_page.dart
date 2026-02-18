import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pin2help2/widget/report_item.dart';
import 'package:pin2help2/home_page/login_form.dart';

const primaryColor = Color(0xffec4b4b);

class FullReportPage extends StatefulWidget {
  final List<ReportItem> reports;
  final File? image;
  final String animalcategory;
  final String helpNeeded;

  const FullReportPage({
    Key? key,
    required this.reports,
    required this.image,
    required this.animalcategory,
    required this.helpNeeded,
  }) : super(key: key);

  @override
  State<FullReportPage> createState() => _FullReportPageState();
}

class _FullReportPageState extends State<FullReportPage> {
  final _formKey = GlobalKey<FormState>();

  String _animalCategory = 'Injured Dog';
  String _helpNeeded = 'Vet';

  File? image;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    image = widget.image;
    _animalCategory =
    widget.animalcategory.isNotEmpty ? widget.animalcategory : 'Injured Dog';
    _helpNeeded =
    widget.helpNeeded.isNotEmpty ? widget.helpNeeded : 'Vet';
  }

  // ================= IMAGE PICK (LOCAL ONLY) =================

  Future<void> pickimagefromgallery() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  Future<void> pickimagefromcamera() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 75,
    );
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  // ================= FIREBASE SAVE =================
  Future<void> _saveReportToFirebase() async {
    try {
      setState(() => isLoading = true);

      await FirebaseFirestore.instance.collection('reports').add({
        'email': LogInForm.emailController.text.trim(),
        'animalCategory': _animalCategory,
        'helpNeeded': _helpNeeded,

        // 🔴 IMAGE UPLOAD DISABLED
        'imageUrl': null,

        'location': null,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Report saved successfully')),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Full Report Page',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IMAGE PREVIEW (LOCAL ONLY)
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: image == null
                      ? const Center(
                    child: Icon(Icons.image,
                        size: 50, color: Colors.grey),
                  )
                      : Image.file(image!, fit: BoxFit.contain),
                ),
              ),

              const SizedBox(height: 16),

              // IMAGE BUTTONS (LOCAL ONLY)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: pickimagefromgallery,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      icon: Image.asset(
                        'assets/image/gallery.png',
                        height: 22,
                        width: 22,
                      ),
                      label: const Text('Upload',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: pickimagefromcamera,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      icon: Image.asset(
                        'assets/image/camera.png',
                        height: 22,
                        width: 22,
                      ),
                      label: const Text('Camera',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              _buildDropdown(
                label: 'Animal Category',
                value: _animalCategory,
                items: ['Injured Dog', 'Cat', 'Bird', 'Other'],
                onChanged: (v) =>
                    setState(() => _animalCategory = v!),
              ),

              const SizedBox(height: 20),

              _buildDropdown(
                label: 'Help Needed',
                value: _helpNeeded,
                items: ['Vet', 'Food', 'Shelter', 'Rescue'],
                onChanged: (v) =>
                    setState(() => _helpNeeded = v!),
              ),

              const SizedBox(height: 30),

              Center(
                child: SizedBox(
                  width: 220,
                  height: 50,
                  child: InkWell(
                    onTap: isLoading ? null : _saveReportToFirebase,
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xffec4b4b),
                            Color(0xffff7a18),
                          ],
                        ),
                      ),
                      child: isLoading
                          ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(
                              Colors.white),
                        ),
                      )
                          : const Text(
                        'Save',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style:
            TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            onChanged: onChanged,
            items: items
                .map(
                  (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
                .toList(),
          ),
        ),
        const Divider(),
      ],
    );
  }
}