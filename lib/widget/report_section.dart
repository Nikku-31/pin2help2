import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pin2help2/home_page/login_form.dart';
import 'package:pin2help2/screens/full_report_page.dart';
import 'package:pin2help2/widget/report_item.dart';

const primaryColor = Color(0xffec4b4b);

class ReportSection extends StatefulWidget {
  final LatLng? selectedLocation;

  const ReportSection({Key? key, this.selectedLocation}) : super(key: key);

  @override
  State<ReportSection> createState() => _ReportSectionState();
}

class _ReportSectionState extends State<ReportSection> {
  final _formKey = GlobalKey<FormState>();

  String _animalCategory = 'Injured Dog';
  String _helpNeeded = 'Vet';

  final List<ReportItem> _reports = [];
  LatLng? _currentLocation;

  File? image; // image optional (LOCAL ONLY)

  @override
  void didUpdateWidget(covariant ReportSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedLocation != null &&
        widget.selectedLocation != oldWidget.selectedLocation) {
      _currentLocation = widget.selectedLocation;
    }
  }

  Future<void> pickimagefromgallery() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  Future<void> pickimagefromcamera() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  // ================= FIREBASE SAVE =================
  Future<void> _saveReportToFirebase() async {
    try {
      await FirebaseFirestore.instance.collection('reports').add({
        'email': LogInForm.emailController.text.trim(),
        'animalCategory': _animalCategory,
        'helpNeeded': _helpNeeded,

        // 🔴 IMAGE UPLOAD DISABLED (COMMENTED)
        'imageUrl': null,

        'location': _currentLocation != null
            ? {
          'lat': _currentLocation!.latitude,
          'lng': _currentLocation!.longitude,
        }
            : null,

        'createdAt': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Report stored successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // ================= SUBMIT =================
  void _submitVerify() async {
    // Firestore store
    await _saveReportToFirebase();

    // Local list (UI purpose only)
    final report = ReportItem(
      title: _animalCategory,
      description: 'Help needed: $_helpNeeded',
      animalType: _animalCategory,
      coordinates: _currentLocation != null
          ? '${_currentLocation!.latitude.toStringAsFixed(4)}, '
          '${_currentLocation!.longitude.toStringAsFixed(4)}'
          : 'No location',
      timestamp: DateTime.now(),
    );

    setState(() {
      _reports.insert(0, report);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Material(
          elevation: 4,
          color: Colors.white,
          child: Column(
            children: [
              /// HEADER
              Container(
                color: primaryColor,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.report, color: Colors.white),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Report Animal',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.open_in_full, color: Colors.white),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FullReportPage(
                              reports: _reports,
                              image: image,
                              animalcategory: _animalCategory,
                              helpNeeded: _helpNeeded,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              /// BODY
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// IMAGE PREVIEW (LOCAL ONLY)
                        SizedBox(
                          height: 180,
                          child: image == null
                              ? const Center(
                            child: Icon(
                              Icons.image,
                              size: 50,
                              color: Colors.grey,
                            ),
                          )
                              : Image.file(image!, fit: BoxFit.contain),
                        ),

                        const SizedBox(height: 16),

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
                                label: const Text(
                                  'Upload',
                                  style: TextStyle(color: Colors.white),
                                ),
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
                                label: const Text(
                                  'Camera',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        DropdownButton<String>(
                          value: _animalCategory,
                          isExpanded: true,
                          items: ['Injured Dog', 'Cat', 'Bird', 'Other']
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _animalCategory = v!),
                        ),

                        const SizedBox(height: 20),

                        DropdownButton<String>(
                          value: _helpNeeded,
                          isExpanded: true,
                          items: ['Vet', 'Food', 'Shelter', 'Rescue']
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _helpNeeded = v!),
                        ),

                        const SizedBox(height: 30),

                        Center(
                          child: SizedBox(
                            width: 220,
                            height: 50,
                            child: InkWell(
                              onTap: _submitVerify,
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
                                child: const Text(
                                  'Completed',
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}