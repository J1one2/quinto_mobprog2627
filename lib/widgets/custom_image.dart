import 'package:flutter/material.dart';

/// Rectangular image na kayang mag-asset, network, at may fallback.
class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final String? path;
  final double? width, height;
  final BoxFit fit;

  bool get _isNetwork => path!.startsWith('http');

  @override
  Widget build(BuildContext context) {
    // Fallback kapag empty o null
    if (path == null || path!.trim().isEmpty) {
      return _fallback();
    }

    if (_isNetwork) {
      return Image.network(
        path!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _fallback(),
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: Colors.grey.shade200,
            alignment: Alignment.center,
            child: const CircularProgressIndicator(strokeWidth: 2),
          );
        },
      );
    }

    return Image.asset(
      path!,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }

  Widget _fallback() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade300,
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
    );
  }
}

/// Bilog na avatar na gumagamit ng CustomImage. May person icon kapag empty o error.
class CustomAvatar extends StatelessWidget {
  const CustomAvatar({
    super.key,
    required this.imagePath,
    required this.radius,
  });

  final String? imagePath;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && imagePath!.trim().isNotEmpty;

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey.shade300,
      child: hasImage
          ? ClipOval(
              child: Image(
                image: imagePath!.startsWith('http')
                    ? NetworkImage(imagePath!) as ImageProvider
                    : AssetImage(imagePath!),
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.person, size: radius, color: Colors.grey),
              ),
            )
          : Icon(Icons.person, size: radius, color: Colors.grey),
    );
  }
}
