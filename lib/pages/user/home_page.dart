import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:tibbiy_daftar/pages/user/account/account_page.dart';
import 'package:tibbiy_daftar/pages/user/history/history_page.dart';
import 'package:tibbiy_daftar/pages/user/main/main_page.dart';
import 'package:tibbiy_daftar/pages/user/recomended/recomended_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    MainPage(),
    HistoryPage(),
    RecomendedPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: SalomonBottomBar(
          currentIndex: currentIndex,
          onTap: (i) => setState(() => currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: SvgPicture.asset(
                'assets/icons/home.svg',
                color: currentIndex == 0 ? Colors.redAccent : Colors.grey,
                width: 26,
              ),
              title: const Text('Главная'),
              selectedColor: Colors.redAccent,
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(
                'assets/icons/history.svg',
                color: currentIndex == 1 ? Colors.redAccent : Colors.grey,
                width: 26,
              ),
              title: const Text('История анализов'),
              selectedColor: Colors.redAccent,
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(
                'assets/icons/recomended.svg',
                color: currentIndex == 2 ? Colors.redAccent : Colors.grey,
                width: 26,
              ),
              title: const Text('Рекомендации'),
              selectedColor: Colors.redAccent,
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(
                'assets/icons/user.svg',
                color: currentIndex == 3 ? Colors.redAccent : Colors.grey,
                width: 26,
              ),
              title: const Text('Аккаунт'),
              selectedColor: Colors.redAccent,
            ),
          ],
        ),
      ),
    );
  }
}
