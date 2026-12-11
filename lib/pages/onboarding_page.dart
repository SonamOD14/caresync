import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../widgets/custom_button.dart';
import '../widgets/onboarding_content.dart';

// Three swipeable onboarding screens with Skip, dots and Next button
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();
  int currentPage = 0;

  // Data for the 3 slides
  final List<Map<String, String>> slides = [
    {
      'image': 'assets/images/onboarding1.png',
      'title': 'Organize your workflow with clarity',
      'description': 'Keep patient notes, schedules, and daily tasks structured in one calm, reliable workspace.',
    },
    {
      'image': 'assets/images/onboarding2.png',
      'title': 'Smart tracking at full speed',
      'description': 'Track daily milestones, review care plans, and celebrate every step forward with clarity.',
    },
    {
      'image': 'assets/images/onboarding3.png',
      'title': 'Reach Your Health Goals',
      'description': 'Monitor your vitals, daily progress, and clinical milestones in real time with zero-latency updates.',
    },
  ];

  void goToLogin() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  void nextPage() {
    if (currentPage == slides.length - 1) {
      goToLogin();
    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isLastPage = currentPage == slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button (top right)
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: goToLogin,
                child: const Text(
                  'Skip',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),

            // The slides
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: slides.length,
                onPageChanged: (index) => setState(() => currentPage = index),
                itemBuilder: (context, index) => OnboardingContent(
                  image: slides[index]['image']!,
                  title: slides[index]['title']!,
                  description: slides[index]['description']!,
                ),
              ),
            ),

            // Dots (the active one is wider)
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(slides.length, (index) {
                bool active = index == currentPage;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? primaryColor : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),

            // Next / Get Started button
            Padding(
              padding: const EdgeInsets.all(24),
              child: CustomButton(
                text: isLastPage ? 'Get Started' : 'Next',
                onPressed: nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
