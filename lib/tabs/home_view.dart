import 'package:flutter/material.dart';
import 'package:islami_app/app_colors.dart';
import 'package:islami_app/tabs/hadeeth_tab/hadeth_view.dart';
import 'package:islami_app/tabs/quran_tab/quran_view.dart';
import 'package:islami_app/tabs/sebha_tab/TasbeehPage.dart';



class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedIndex = 0;
  List<Widget> screens = [
    QranView(),
    HadethView(),
    TasbeehPage(),
   
    Center(
      child: Text('radio'),
    ),
    Center(
      child: Text('time'),
    )
  ];
  List<String> backGrounds = [
    '',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(
                'assets/images/photos/background_qran.png',
              ),
              fit: BoxFit.fill)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: screens[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (value) {
            setState(() {
              selectedIndex = value;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.PrimaryColor,
          selectedItemColor: Colors.white,

          showUnselectedLabels: false,

         
          items: [
            _bottomNavItem(
              iconPath: 'assets/images/icons/ic_book.png',
              label: 'Quran',
              isActive: selectedIndex == 0,
            ),
            _bottomNavItem(
              iconPath: 'assets/images/icons/ic_hadeth.png',
              label: 'Hadeth',
              isActive: selectedIndex == 1,
            ),
            _bottomNavItem(
              iconPath: 'assets/images/icons/ic_sebha.png',
              label: 'Sebha',
              isActive: selectedIndex == 2,
            ),
            _bottomNavItem(
              iconPath: 'assets/images/icons/ic_radio.png',
              label: 'Radio',
              isActive: selectedIndex == 3,
            ),
            _bottomNavItem(
              iconPath: 'assets/images/icons/ic_time.png',
              label: 'Time',
              isActive: selectedIndex == 4,
            ),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _bottomNavItem({
    required String iconPath,
    required String label,
    required bool isActive,
  }) {
    return BottomNavigationBarItem(
      icon: Image.asset(
        iconPath,
        color: isActive ? Colors.white : Colors.black,
        height: 28,
      ),
      activeIcon: Container(
        width: 60,
        height: 34,
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: AppColors.SecondaryColor.withOpacity(0.6),
            // shape: BoxShape.circle,
            borderRadius: BorderRadius.horizontal(
              left: const Radius.circular(55),
              right: const Radius.circular(55),
            )),
        child: Image.asset(
          iconPath,
          color: Colors.white,
          height: 28,
        ),
      ),
      label: label,
    );
  }
}