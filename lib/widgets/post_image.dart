import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quinto_labact1a/widgets/custom_image.dart';

class PostImage extends StatelessWidget {
  final String imagePath;
  const PostImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return CustomImage(
      path: imagePath,
      width: double.infinity,
      height: 180.h,
      fit: BoxFit.cover,
    );
  }
}
