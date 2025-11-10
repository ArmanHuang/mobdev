import 'package:flutter/material.dart';
import 'theme.dart';

class ButtonFormStyle extends StatelessWidget {
  const ButtonFormStyle({
    super.key,
    required this.textName,
    required this.onTap,
    this.isLoading = false,
    this.widthSize,
    this.iconName,
    this.color = const Color(0xFFF8B600),
    this.colorIcon,
    this.style,
  });

  final String textName;
  final Function() onTap;
  final bool isLoading;
  final double? widthSize;
  final IconData? iconName;
  final Color? color;
  final Color? colorIcon;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthSize ?? MediaQuery.of(context).size.width,
      height: 50,
      child: TextButton(
        onPressed: isLoading ? null : onTap,
        style: TextButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (iconName != null) ...[
                    Icon(
                      iconName,
                      color: colorIcon ?? Colors.white,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    textName,
                    style: style ?? largeText.copyWith(color: Colors.white),
                  ),
                ],
              ),
      ),
    );
  }
}
