import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyAppFunctions {
  static Future<void> showMessage(
    BuildContext context,
    String message, {
    String title = 'Obaveštenje',
  }) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('U redu'),
          ),
        ],
      ),
    );
  }

  static Future<bool> confirm(BuildContext context, String message) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Potvrda'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Otkaži'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Potvrdi'),
            ),
          ],
        ),
      ) ??
      false;
  static Future<XFile?> pickImage(ImageSource source) =>
      ImagePicker().pickImage(source: source, imageQuality: 85, maxWidth: 1800);
  static Future<XFile?> chooseImage(BuildContext context) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Galerija'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Kamera'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    return source == null ? null : pickImage(source);
  }
}
