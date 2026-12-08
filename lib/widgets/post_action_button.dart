import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quinto_labact1a/constant.dart';
import 'package:quinto_labact1a/widgets/custom_text.dart';

class PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final VoidCallback onPressed;

  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColor, size: 16.sp),
      label: CustomText(text: label, fontSize: 12.sp, color: fbDarkPrimary),
    );
  }
}
