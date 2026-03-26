import 'package:flutter/material.dart';
import 'package:medigo/core/constant/app_color.dart';

import 'package:medigo/features/auth/presentation/views/login_screen.dart';
import 'package:medigo/features/onboarding/data/datasource/onboarding_datasource.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentIndex < OnboardingDataSource.onboardingItems.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _onSkip();
    }
  }

  void _onSkip() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor:
          Colors.white, // Or a background color matching the image/theme
      body: Stack(
        children: [
          // 1. Full width image at the top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.6, // Takes up 60% of screen height
            child: Image.asset(
              OnboardingDataSource.onboardingItems[_currentIndex].image,
              fit: BoxFit.cover,
            ),
          ),

          // 2. Curved Container for Text and Controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height:
                size.height *
                0.45, // Overlaps slightly or takes remaining space
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title and Description within PageView to animate text if desired
                    // Or since image handles the main change, we just update text based on index
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            OnboardingDataSource
                                .onboardingItems[_currentIndex]
                                .title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            OnboardingDataSource
                                .onboardingItems[_currentIndex]
                                .description,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Centered Dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        OnboardingDataSource.onboardingItems.length,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 8,
                          width: _currentIndex == index ? 24 : 8,
                          decoration: BoxDecoration(
                            color:
                                _currentIndex == index
                                    ? AppColor.primary
                                    : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Large Next Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _onNext,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          _currentIndex ==
                                  OnboardingDataSource.onboardingItems.length -
                                      1
                              ? "Get Started"
                              : "Next",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Invisible PageView to handle swipe gestures on top of everything
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.6, // Only cover the image area
            child: PageView.builder(
              controller: _pageController,
              itemCount: OnboardingDataSource.onboardingItems.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return const SizedBox(); // Transparent touch target
              },
            ),
          ),
        ],
      ),
    );
  }
}
