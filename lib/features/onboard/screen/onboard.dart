import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_design/material_design.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/onboard/notifier/auth_controller.dart';
import 'package:oviora/model/user_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardScreen extends ConsumerStatefulWidget {
  const OnboardScreen({super.key});

  @override
  ConsumerState<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends ConsumerState<OnboardScreen> {
  int currentIndex = 0;

  final controller = PageController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  //
  Future<void> _routeFromAuth() async {
    bool navigated = false;

    final setUpRoutes = {

      0: '/user-details',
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
    int height = MediaQuery.of(context).size.height.toInt();

    final auth = ref.watch(authNotifierProvider.notifier);
    final authState = ref.watch(authNotifierProvider);
    ref.listen(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            _routeFromAuth();
          }
        },
        error: (e, st) {
          final errorMessage = Utils.friendlyAuthError(e);
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(errorMessage)));
        },
      );
    });
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 16.0,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: height * 0.6,

                      child: PageView.builder(
                        itemCount: Utils.carouselmages.length,
                        controller: controller,
                        onPageChanged: (index) {
                          setState(() {
                            currentIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                Utils.carouselmages[index]['image'],
                                height: 300,
                              ),
                              Text(
                                Utils.carouselmages[index]['title'],
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24.0,
                                ),
                                child: Text(
                                  Utils.carouselmages[index]['subtitle'],
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(fontSize: 13),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    SmoothPageIndicator(
                      controller: controller,
                      count: Utils.carouselmages.length,
                      effect: ExpandingDotsEffect(
                        activeDotColor: Theme.of(context).colorScheme.primary,
                        dotColor: Colors.grey.shade400,
                        dotHeight: 8,
                        dotWidth: 8,

                        expansionFactor: 3,
                      ),
                    ),
                    Spacer(),

                    ElevatedButton(
                      onPressed: () {
                        auth.signInWithGoogle();
                      },
                      child: Row(
                        mainAxisAlignment: .center,
                        children: [
                          Text(
                            'Get started',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(fontSize: 13, fontWeight: .bold),
                          ),
                          SizedBox(width: 10),
                          Image.asset("assets/google.png", height: 20),
                        ],
                      ),
                    ),

                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            authState.isLoading
                ? Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: .5),
                      ),
                      child: Center(
                        child: M3ELoadingIndicator(
                          containerColor: Colors.purple,
                        ),
                      ),
                    ),
                  )
                : Positioned.fill(child: SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
