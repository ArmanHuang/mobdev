import 'package:flutter/material.dart';
import 'theme.dart';
import 'assets_locations.dart';

class CardDashboard extends StatelessWidget {
  const CardDashboard({
    super.key,
    required this.textLabel,
    required this.subLabel,
    required this.iconSize,
    required this.iconName,
  });

  final String textLabel;
  final String subLabel;
  final double iconSize;
  final String iconName;

  @override
  Widget build(BuildContext context) {
    // Responsiveness: ukuran icon menyesuaikan layar kecil/besar
    final screenWidth = MediaQuery.of(context).size.width;
    final adjustedIconSize = iconSize * (screenWidth > 600 ? 1.5 : 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      child: Card(
        color: whiteColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: shadowColor.withOpacity(0.3),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Image(
                image: AssetLocations.iconLetak(iconName),
                width: adjustedIconSize,
                height: adjustedIconSize,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      textLabel,
                      style: largeText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subLabel,
                      style: mediumText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
