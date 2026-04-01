import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';

class IconCircleButton extends StatelessWidget {
  const IconCircleButton({
    super.key,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    this.size = AppSizes.iconButton,
    this.onPressed,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final double size;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
          backgroundColor: backgroundColor,
          foregroundColor: iconColor,
          elevation: 0,
        ),
        child: Icon(icon, size: size * 0.45),
      ),
    );
  }
}
