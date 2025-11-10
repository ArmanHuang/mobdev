import 'package:flutter/material.dart';
import 'app_bar_back.dart';
import 'card_dashboard.dart';
import 'assets_locations.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: const AppBarBack(
        title: "Home Page",
        showBackButton: false, // ✅ Hilangkan tombol back
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              isTablet ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            Center(
              child: SizedBox(
                width: isTablet ? 180 : 120,
                height: isTablet ? 180 : 120,
                child: Image(
                  image: AssetLocations.iconLocation('smartgate'),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 30),

            GestureDetector(
              onTap: () => Get.toNamed('/detail'),
              child: CardDashboard(
                textLabel: "Dashboard Utama",
                subLabel: "Klik untuk melihat detail",
                iconSize: isTablet ? 70 : 50,
                iconName: 'smartgate',
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
