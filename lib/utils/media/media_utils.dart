import 'dart:io';

import 'package:image_picker/image_picker.dart';

Future<File?> pickImage() async {
  final ImagePicker picker = ImagePicker();
  final XFile? pickedFile = await picker.pickImage(
    source: ImageSource.camera,
    imageQuality: 20
  );

  if (pickedFile != null) {
    return File(pickedFile.path);
  }
  return null;
}