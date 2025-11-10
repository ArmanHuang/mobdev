import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:get/get.dart';
import 'theme.dart';

class AppBarBack extends StatelessWidget implements PreferredSizeWidget {
  const AppBarBack({
    super.key,
    required this.title,
    this.isSearchMode = false,
    this.searchController,
    this.onChanged,
    this.showBackButton = true, // ✅ Tambahan baru
  });

  final String title;
  final bool isSearchMode;
  final TextEditingController? searchController;
  final ValueChanged<String>? onChanged;
  final bool showBackButton; // ✅ Tambahan baru

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: blueColor,
      shadowColor: shadowColor,
      elevation: 2,
      leading: showBackButton // ✅ Cek apakah tombol back ditampilkan
          ? IconButton(
              icon: Icon(
                FeatherIcons.chevronLeft,
                size: 30,
                color: whiteColor,
              ),
              onPressed: () => Get.back(result: true),
            )
          : null, // Tidak menampilkan tombol apa pun
      title: isSearchMode
          ? TextField(
              controller: searchController,
              style: mediumCardText.copyWith(color: whiteColor),
              decoration: InputDecoration(
                hintText: 'Search $title...',
                hintStyle: mediumText14.copyWith(
                  color: whiteColor.withOpacity(0.7),
                ),
                border: InputBorder.none,
              ),
              onChanged: onChanged,
            )
          : Text(
              title,
              style: mediumCardText.copyWith(color: whiteColor),
            ),
      centerTitle: true, // biar rapi di tengah
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
