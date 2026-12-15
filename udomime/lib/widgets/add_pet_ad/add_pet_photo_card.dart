import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';

class AddPetPhotoCard extends StatelessWidget {
  const AddPetPhotoCard({
    super.key,
    required this.pickedImage,
    required this.imageUrlController,
    required this.onPickPhoto,
  });

  final XFile? pickedImage;
  final TextEditingController imageUrlController;
  final VoidCallback onPickPhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.ink, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.ink,
            offset: Offset(3.5, 3.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SubtitleTextWidget(
            'Fotografija ljubimca',
            fontSize: 13,
            color: AppColors.ink,
            fontWeight: FontWeight.w700,
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onPickPhoto,
            child: Container(
              height: 165,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.surfaceGreenSoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.ink, width: 2),
              ),
              clipBehavior: Clip.antiAlias,
              child: pickedImage != null
                  ? Image.file(
                      File(pickedImage!.path),
                      fit: BoxFit.cover,
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: AppColors.orangeAccent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.ink,
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.add_photo_alternate_outlined,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const SubtitleTextWidget(
                          'Izaberi fotografiju iz galerije ili kamere',
                          fontSize: 13,
                          color: AppColors.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: imageUrlController,
            decoration: const InputDecoration(
              hintText: 'ili unesi link fotografije (opciono)',
              prefixIcon: Icon(Icons.link, color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
