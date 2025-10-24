import 'package:flutter/material.dart';
import 'package:tibbiy_daftar/services/style/app_style.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> analyses = [
      {
        'date': '12.10.2025',
        'type': 'Umumiy qon tahlili',
        'place': 'Respublika klinik laboratoriyasi',
        'status': 'Tayyor',
      },
      {
        'date': '08.10.2025',
        'type': 'Qon biokimyosi',
        'place': 'Medmarkaz "Salomatlik+"',
        'status': 'Kutilmoqda',
      },
      {
        'date': '01.10.2025',
        'type': 'Siydik tahlili',
        'place': '5-shahar poliklinikasi',
        'status': 'Tayyor',
      },
      {
        'date': '22.09.2025',
        'type': 'PZR testi',
        'place': 'Invitro klinikasi',
        'status': 'Tayyor',
      },
      {
        'date': '15.09.2025',
        'type': 'Immunogramma',
        'place': 'Oilaviy diagnostika markazi',
        'status': 'Kutilmoqda',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Analizlar tarixi',
          style: AppStyle.fontStyle.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.redAccent,
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        itemCount: analyses.length,
        itemBuilder: (context, index) {
          final item = analyses[index];
          final bool isReady = item['status'] == 'Tayyor';

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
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
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              title: Text(
                item['type']!,
                style: AppStyle.fontStyle.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['place']!,
                      style: AppStyle.fontStyle.copyWith(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sana: ${item['date']}',
                      style: AppStyle.fontStyle.copyWith(
                        color: Colors.grey[600],
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isReady ? Icons.check_circle : Icons.timelapse,
                    color: isReady ? Colors.green : Colors.orange,
                    size: 26,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['status']!,
                    style: AppStyle.fontStyle.copyWith(
                      color: isReady ? Colors.green : Colors.orange,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
