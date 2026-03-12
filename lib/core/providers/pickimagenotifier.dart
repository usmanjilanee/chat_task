import 'dart:typed_data';

import 'package:chatapp/core/utils.dart';
import 'package:flutter_riverpod/legacy.dart';

final imageProvider = StateNotifierProvider<ImageNotifier, Uint8List?>((ref) {
  return ImageNotifier();
});

class ImageNotifier extends StateNotifier<Uint8List?> {
  ImageNotifier() : super(null);

  Future<void> pickImage() async {
    final file = await pickimagefromgallery();

    if (file == null) return;

    state = await file.readAsBytes();
  }

  void clearImage() {
    state = null;
  }
}
