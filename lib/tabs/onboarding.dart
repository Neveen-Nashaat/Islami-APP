import 'package:flutter/material.dart';
import 'package:islami_app/app_colors.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": "assets/onboarding/onboarding1.png",
      "title": "Welcome To Islmi App",
      "subtitle": "",
    },
    {
      "image": "assets/onboarding/onboarding2.png",
      "title": "Welcome To Islmi",
      "subtitle": "We Are Very Excited To Have You In Our Community",
    },
    {
      "image": "assets/onboarding/onboarding3.png",
      "title": "Reading the Quran",
      "subtitle": "Read, and your Lord is the Most Generous",
    },
    {
      "image": "assets/onboarding/onboarding4.png",
      "title": "Bearish",
      "subtitle": "Praise the name of your Lord, the Most High",
    },
    {
      "image": "assets/onboarding/onboarding5.png",
      "title": "Holy Quran Radio",
      "subtitle":
          "You can listen to the Holy Quran Radio through the application for free and easily",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.SecondaryColor,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/onboarding/logoOnboarding.png",
                      
                       ),
                  SizedBox(height: 10),
                  Image.asset(
                    onboardingData[index]["image"]!,
                    
                  ),
                  
                  Text(
                    onboardingData[index]["title"]!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      color: AppColors.PrimaryColor,
                    ),
                  ),
                  SizedBox(height: 10),
                  if (onboardingData[index]["subtitle"]!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Text(
                        onboardingData[index]["subtitle"]!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.PrimaryColor,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),

          
          Positioned(
            bottom: 30
            ,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  width: currentPage == index ? 20 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? AppColors.PrimaryColor
                        : AppColors.ThirdColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ),

         
          Positioned(
            bottom: 20,
            right: 20,
            child: TextButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:AppColors.SecondaryColor,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                if (currentPage < onboardingData.length - 1) {
                  _pageController.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  Navigator.pushReplacementNamed(context, '/home');
                  
                }
              },
              child: Text(
                currentPage == onboardingData.length - 1 ? "Done" : "Next",
                style: TextStyle(
                  color: AppColors.PrimaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

         
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
