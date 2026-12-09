import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'dart:typed_data';

import 'package:hello_ensia/core/theme/app_colors.dart';

class PhotoUploadArea extends StatelessWidget {
  final Uint8List? imageBytes;
  final VoidCallback onTap;

  const PhotoUploadArea({super.key, this.imageBytes, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: AppColors.authCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.authBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: imageBytes == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    size: 38,
                    color: AppColors.authAccent,
                  ),
                  SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context).addPhoto,
                    style: TextStyle(
                      color: AppColors.authText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  Image.memory(imageBytes!, fit: BoxFit.cover),
                  Align(
                    alignment: AlignmentDirectional.bottomEnd,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.authBackground.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
