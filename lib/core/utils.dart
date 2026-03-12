import 'dart:typed_data';

import 'package:cloudinary/cloudinary.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<XFile?> pickimagefromgallery() async {
  ImagePicker picker = ImagePicker();
  final XFile? picked = await picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 85,
  );

  if (picked != null) {
    return picked;
  } else {
    return null;
  }
}

Future<String?> uploadimagetocloudinary(Uint8List? selectedImage) async {
  final cloudinary = Cloudinary.signedConfig(
    apiKey: dotenv.env["API_KEY"] ?? "",
    apiSecret: dotenv.env["API_SECRET"] ?? "",
    cloudName: dotenv.env["CLOUD_NAME"] ?? "",
  );
  final fileId = Uuid().v4();
  final response = await cloudinary.upload(
    fileBytes: selectedImage,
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
