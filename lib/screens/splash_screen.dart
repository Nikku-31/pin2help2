import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pin2help2/screens/terms_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pin2help2/screens/map_report_combined.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  bool _initialized = false;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);

    _controller = VideoPlayerController.asset('assets/videos/splash.mp4')
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() => _initialized = true);
        _controller
          ..setVolume(0)
          ..play()
          ..setLooping(false);
        _fadeController.forward();
      });

    _controller.addListener(_videoListener);
  }

  void _videoListener() {
    if (!_controller.value.isInitialized) return;

    final position = _controller.value.position;
    final duration = _controller.value.duration;

    if (position >= duration - const Duration(milliseconds: 300) &&
        !_navigated) {
      _navigated = true;
      _handleNavigation();
    }
  }

  Future<void> _handleNavigation() async {
    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final acceptedTerms = prefs.getBool('accepted_terms') ?? false;

    if (!acceptedTerms) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showTermsDialog(context);
      });
      return;
    }

    // FIREBASE AUTH CHECK
    final user = FirebaseAuth.instance.currentUser;

    if (user != null && user.emailVerified) {
      // Already verified → HOME
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const MapReportCombinedScreen(),
        ),
      );
    } else {
      // Not verified / not logged in → LOGIN
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_videoListener);
    _controller.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () {
          if (!_navigated) {
            _navigated = true;
            _handleNavigation();
          }
        },
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.location_pin, size: 70, color: Colors.red),
                  SizedBox(height: 10),
                  Text(
                    'Pin2help',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ],
              ),
              if (_initialized)
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SizedBox(
                    width: size.width * 0.75,
                    height: size.height * 0.45,
                    child: AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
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
