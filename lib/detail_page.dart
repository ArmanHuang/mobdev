import 'package:flutter/material.dart';
import 'app_bar_back.dart';
import 'assets_locations.dart';
import 'card_dashboard.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBarBack(title: "Detail Page"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              isTablet ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            // Logo di tengah
            Center(
              child: SizedBox(
                width: isTablet ? 180 : 120,
                height: isTablet ? 180 : 120,
                child: Image(
                  image: AssetLocations.iconLocation('smartgate'), // cukup 'smartgate'
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 3 CardDashboard
            CardDashboard(
              textLabel: "Informasi Kendaraan",
              subLabel:
                  "Menampilkan daftar kendaraan yang masuk dan keluar hari ini.",
              iconSize: isTablet ? 70 : 50,
              iconName: 'car',
            ),
            CardDashboard(
              textLabel: "Status Gate",
              subLabel: "Gate saat ini: Terbuka / Tertutup. Update real-time.",
              iconSize: isTablet ? 70 : 50,
              iconName: 'gate',
            ),
            CardDashboard(
              textLabel: "Aktivitas Terakhir",
              subLabel:
                  "Menampilkan 5 kendaraan terakhir yang melewati gate.",
              iconSize: isTablet ? 70 : 50,
              iconName: 'activity',
            ),
          ],
        ),
      ),
    );
  }
}
