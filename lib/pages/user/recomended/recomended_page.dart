import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tibbiy_daftar/services/style/app_style.dart';

class RecomendedPage extends StatelessWidget {
  const RecomendedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> recommendations = [
      {
        'title': 'Umumiy qon tahlilini topshiring',
        'desc':
            'So‘nggi tahlil 6 oydan ko‘proq vaqt oldin o‘tkazilgan. Organizm holatini kuzatish uchun qayta topshirish tavsiya etiladi.',
        'icon': 'assets/icons/blood.svg',
      },
      {
        'title': 'Jismoniy faollikni oshiring',
        'desc':
            'Sizning harakatingiz me’yordan past. Har kuni kamida 30 daqiqa yurish yoki ertalabki badantarbiya qo‘shing.',
        'icon': 'assets/icons/run.svg',
      },
      {
        'title': 'Vitamin D darajasini tekshiring',
        'desc':
            'Mavsum va hududga qarab vitamin D yetishmovchiligi ehtimoli bor. Tahlil topshiring va zarur bo‘lsa D3 qabul qiling.',
        'icon': 'assets/icons/sun.svg',
      },
      {
        'title': 'Qon bosimingizni nazorat qiling',
        'desc':
            'So‘nggi haftadagi ko‘rsatkichlar me’yordan yuqori. Ertalab va kechqurun o‘lchang hamda natijalarni yozib boring.',
        'icon': 'assets/icons/heart.svg',
      },
      {
        'title': 'Uyqu sifatiga e’tibor bering',
        'desc':
            'Uyqu yetishmasligi kayfiyat va diqqatni pasaytiradi. Har kuni kamida 7 soat uxlashga harakat qiling.',
        'icon': 'assets/icons/sleep.svg',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Maslahatchi AI tavsiyalari',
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Assalomu alaykum, Abdulaziz',
                    style: AppStyle.fontStyle.copyWith(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'So‘nggi tahlillar va faoliyatingiz asosida siz uchun bugungi tavsiyalar tayyorladim:',
                    style: AppStyle.fontStyle.copyWith(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ...recommendations.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.redAccent.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      item['icon']!,
                      height: 28,
                      width: 28,
                      colorFilter: const ColorFilter.mode(
                        Colors.redAccent,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  title: Text(
                    item['title']!,
                    style: AppStyle.fontStyle.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      item['desc']!,
                      style: AppStyle.fontStyle.copyWith(
                        fontSize: 13.5,
                        color: Colors.grey[700],
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
