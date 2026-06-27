import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/model/user_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _routeFromAuth();
  }

  Future<void> _routeFromAuth() async {
    bool navigated = false;

    final setUpRoutes = {
      // 0: '/questionaire',
      // 1: '/user-details',
      // 2: '/notifications-setup',
      // 3: '/home',


   //    0: '/questionaire',
      0: '/user-details',
   //   2: '/notifications-setup',
      1: '/home',
    };

    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted || navigated) return;
    navigated = true;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      context.go('/onboard');
      return;
    }

    var setupPage = await Utils.getSetupPage();

    // If setupPage is 0 (default/cleared), check if profile is actually complete.
    // This handles the case where a user cleared app data but has completed onboarding.
    if (setupPage == 0) {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        if (doc.exists) {
          final userModel = UserModel.fromMap(doc.data()!);
          if (userModel.isOnboardingComplete) {
            await Utils.setSetupPage(1);
            setupPage = 1; // User already completed onboarding, go to home
          }
        }
      } catch (e) {
        // If check fails, proceed with setupPage 0 (safe default)
      }
    }

    if (!mounted) return;
    context.go(setUpRoutes[setupPage] ?? '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Image.asset("assets/new_image.png"),
              ),
            ),
            Positioned(
              bottom: 40,
              right: 0,
              left: 0,
              child: Center(child: Text("Welcome to Oviora")),
            ),
          ],
        ),
      ),
    );
  }
}
