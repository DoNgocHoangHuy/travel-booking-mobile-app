import 'package:flutter/material.dart';
import '../theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Find a local guide easily",
      "subtitle": "With Fellow4U, you can find a local guide for your trip easily and explore as the way you want.",
      "image": "assets/images/Group 98.png",
      "background": "assets/images/Vector 8.png",
    },
    {
      "title": "Many tours around the world",
      "subtitle": "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
      "image": "assets/images/Group 99.png",
      "background": "assets/images/Vector 8.png",
    },
    {
      "title": "Create a trip and get offers",
      "subtitle": "Fellow4U helps you save time and get offers from hundred local guides that suit your trip.",
      "image": "assets/images/Group 177.png",
      "background": "",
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
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(),
                        SizedBox(
                          height: 380,
                          child: _buildImagePortion(index),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          onboardingData[index]["title"]!,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          onboardingData[index]["subtitle"]!,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const Spacer(),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      onboardingData.length,
                      (index) => buildDot(index: index),
                    ),
                  ),
                  _currentPage == onboardingData.length - 1
                      ? ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/signup');
                          },
                          child: const Text('GET STARTED'),
                        )
                      : TextButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/signup');
                          },
                          child: const Text('SKIP'),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDot({required int index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 5),
      height: 6,
      width: _currentPage == index ? 20 : 6,
      decoration: BoxDecoration(
        color: _currentPage == index ? AppTheme.primaryColor : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  Widget _buildImagePortion(int index) {
    if (index == 0) return _buildPage1Image();
    if (index == 1) return _buildPage2Image();
    return _buildPage3Image();
  }

  Widget _buildPage1Image() {
    return FittedBox(
      fit: BoxFit.contain,
      child: SizedBox(
        width: 375,
        height: 470,
        child: Stack(
          children: [
            Positioned(
              left: 24, top: 20, width: 347.55, height: 466.16,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Vector%207.png'),
            ),
            Positioned(
              left: 45, top: 65, width: 91.26, height: 39.57,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Vector%205%20(1).png'),
            ),
            Positioned(
              left: 65, top: 169, width: 125.16, height: 278.02,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Group%20108.png'),
            ),
            Positioned(
              left: 175, top: 149, width: 154.16, height: 282.3,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Group%20107.png'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage2Image() {
    return FittedBox(
      fit: BoxFit.contain,
      child: SizedBox(
        width: 375,
        height: 470,
        child: Stack(
          children: [
            Positioned(
              left: 0, top: 40, width: 375, height: 466.16,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Vector%208.png', fit: BoxFit.fill),
            ),
            Positioned(
              left: 222, top: 50, width: 91.26, height: 39.57,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Vector%205%20(1).png'),
            ),
            Positioned(
              left: 41, top: 85, width: 152.18, height: 128.8,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Group%2098.png'),
            ),
            Positioned(
              left: 168, top: 78, width: 153.61, height: 136.68,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Group%2099.png'),
            ),
            Positioned(
              left: 138, top: 170, width: 97.66, height: 291.52,
              child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Group%20101.png'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage3Image() {
    return FittedBox(
      fit: BoxFit.contain,
      child: SizedBox(
        width: 375,
        height: 470,
        child: Center(
          child: Image.network('https://raw.githubusercontent.com/tienvd/flutter_fellow4u/main/assets/images/Group%20177.png', width: 344, height: 423),
        ),
      ),
    );
  }
}
