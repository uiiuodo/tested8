import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class BlobAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;

  const BlobAvatar({super.key, this.imageUrl, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.lightPurple,
        shape:
            BoxShape.circle, // Simple circle for now, can be blob shape later
        gradient: const LinearGradient(
          colors: [AppColors.lightPurple, AppColors.lavender],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl!), // Or FileImage if local
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: imageUrl == null
          ? Icon(Icons.person, color: AppColors.white, size: size * 0.6)
          : null,
    );
  }
}
