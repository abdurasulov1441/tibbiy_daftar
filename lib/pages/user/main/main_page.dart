import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tibbiy_daftar/services/style/app_colors.dart';
import 'package:tibbiy_daftar/services/style/app_style.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      'assets/images/banner1.jpeg',
      'assets/images/banner2.jpeg',
      'assets/images/banner3.jpg',
    ];

    final menuItems = [
      {'icon': 'assets/icons/injection.svg', 'title': 'Emlashlar'},
      {'icon': 'assets/icons/resept.svg', 'title': 'Retseptlar'},
      {'icon': 'assets/icons/pils.svg', 'title': 'Dorixonalar'},
      {'icon': 'assets/icons/doctor.svg', 'title': 'Shifokorlar'},
      {'icon': 'assets/icons/analiz.svg', 'title': 'Tahlillar'},
      {'icon': 'assets/icons/allergy.svg', 'title': 'Allergiyalar'},
      {'icon': 'assets/icons/pencil.svg', 'title': 'Psix hisob'},
      {'icon': 'assets/icons/spravka.svg', 'title': 'Maʼlumotnomalar'},
    ];

    return Scaffold(
      backgroundColor: AppColors.ui,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Asosiy sahifa',
          style: AppStyle.fontStyle.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.redAccent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            CarouselSlider(
              options: CarouselOptions(
                height: 180,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.9,
                autoPlayInterval: const Duration(seconds: 4),
              ),
              items: items.map((item) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    item,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Siz uchun xizmatlar',
                style: AppStyle.fontStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey[800],
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return GestureDetector(
                    onTap: () {
                      // TODO: Sahifaga o'tish
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                        border: Border.all(
                          color: Colors.redAccent.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            item['icon']!,
                            width: 40,
                            color: Colors.redAccent,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            item['title']!,
                            textAlign: TextAlign.center,
                            style: AppStyle.fontStyle.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
