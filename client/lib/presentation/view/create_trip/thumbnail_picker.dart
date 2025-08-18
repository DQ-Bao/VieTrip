import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ThumbnailPicker extends StatelessWidget {
  final File? image;
  final ValueChanged<File> onPicked;

  const ThumbnailPicker({
    super.key,
    required this.image,
    required this.onPicked,
  });

  Future<void> _pickThumbnailImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      onPicked(File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withAlpha(153)),
            image: image != null
                ? DecorationImage(image: FileImage(image!), fit: BoxFit.cover)
                : const DecorationImage(
                    image: AssetImage("assets/default_trip.jpg"),
                    fit: BoxFit.cover,
                  ),
          ),
        ),
      ),
      Material(
        color: Colors.black87.withAlpha(153),
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _pickThumbnailImage,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.camera_alt, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text(
                  "Pick a cover photo",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
