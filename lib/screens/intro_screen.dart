import 'package:flutter/material.dart';
import 'login_screen.dart';


// ---------------- INTRODUCTION / ONBOARDING SCREENS ----------------
class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> introPages = [
    {
      'image': 'assets/images/intro/tattoo_ph_flag.png',
      'text': 'Trace your Filipino roots with traditional temporary tattoo designs',
    },
    {
      'image': 'assets/images/intro/capture_photo.png',
      'text': 'Explore products through Augmented Reality',
    },
    {
      'image': 'assets/images/intro/search.png',
      'text': 'Shop the latest curated collections',
    },
    {
      'image': 'assets/images/intro/cart.png',
      'text': 'Fast delivery and seamless checkout',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: introPages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox( // new
                          height: 260,
                          child: Image.asset(
                            introPages[index]['image']!,
                            fit: BoxFit.contain,
                          ),
                          // old
                          //child: Image.asset(introPages[index]['image']!, fit: BoxFit.contain)
                        ),
                        const SizedBox(height: 32),
                        Text(
                          introPages[index]['text']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(introPages.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 18 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? const Color(0xFFA25D34) : Colors.black26,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text(
                  'Skip',
                  style: TextStyle(fontSize: 16, color: Color(0xFFA25D34)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}