import 'dart:typed_data';

import 'package:chatapp/constants.dart';
import 'package:cloudinary/cloudinary.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

Future<XFile?> pickimagefromgallery() async {
  ImagePicker _picker = ImagePicker();
  final XFile? picked = await _picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 85,
  );

  if (picked != null) {
    return picked;
  } else {
    return null;
  }
}

Future<String?> uploadimagetocloudinary(Uint8List? _selectedImage) async {
  final cloudinary = Cloudinary.signedConfig(
    apiKey: API_KEY,
    apiSecret: API_SECRET,
    cloudName: CLOUD_NAME,
  );
  final fileId = Uuid().v4();
  final response = await cloudinary.upload(
    fileBytes: _selectedImage,
    resourceType: CloudinaryResourceType.image,
    folder: "product_images",
    fileName: "$fileId.jpg",
  );
  if (response.isSuccessful) {
    return response.secureUrl;
  } else {
    return null;
  }
}
