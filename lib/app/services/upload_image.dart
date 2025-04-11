import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
// ignore: depend_on_referenced_packages
import 'package:path_provider/path_provider.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart' as path;
// Future<String?> picknupload() async {
//   final ImagePicker picker = ImagePicker();
//   var image = await picker.pickImage(source: ImageSource.gallery);

//   if (image == null) {
//     return null;
//   }
//   try {
//     // Replace these with your Cloudinary details
//     //   const cloudName = 'dcglyvwza';
//     //   const uploadPreset = 'rideapp';

//     //   final url =
//     //       Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');

//     //   var request = http.MultipartRequest('POST', url);

//     //   // Attach the file and the upload preset
//     //   request.fields['upload_preset'] = uploadPreset;
//     //   request.files.add(await http.MultipartFile.fromPath('file', image.path));

//     //   // Send the request
//     //   var response = await request.send();

//     //   if (response.statusCode == 200) {
//     //     // Handle the response
//     //     var responseData = await response.stream.bytesToString();
//     //     var jsonResponse = json.decode(responseData);
//     //     log("Url is:\n");
//     //     debugPrint(jsonResponse['secure_url']);
//     //     return jsonResponse['secure_url']; // Returns the uploaded file URL
//     //   } else {
//     //     log('Failed to upload. Status code: ${response.statusCode}');
//     //     return null;
//     //   }
//     // } catch (e) {
//     //   log('Error: $e');
//     //   return null;
//     // }
//     // // Create a multipart request

//     var request = http.MultipartRequest(
//         'POST', Uri.parse('https://hoishailhadaapi.tokhon.com/upload'));

//     // Attach the image file
//     request.files.add(
//       await http.MultipartFile.fromPath('image', image.path),
//     );

//     // Send the request
//     var response = await request.send();

//     // Get the response
//     if (response.statusCode == 200) {
//       EasyLoading.dismiss();
//       // Read the response body if necessary
//       var responseData = await response.stream.bytesToString();
//       debugPrint('Response data: $responseData');
//       return json.decode(responseData)[
//           "imageUrl"]; // Assuming the response is the URL or some identifier
//     } else {
//       EasyLoading.dismiss();
//       debugPrint('Failed to upload image. Status code: ${response.statusCode}');
//       return null;
//     }
//   } catch (e) {
//     log('Error: $e');
//     return null;
//   }
// }
Future<String?> picknupload() async {
  EasyLoading.show(status: 'Uploading...');
  final ImagePicker picker = ImagePicker();
  var image =
      await picker.pickImage(source: ImageSource.gallery, imageQuality: 30);
  if (image == null) return null;

  try {
    final dir = await getTemporaryDirectory();
    final targetPath = path.join(
        dir.absolute.path, 'temp_${DateTime.now().millisecondsSinceEpoch}.jpg');

    var compressedImage = await FlutterImageCompress.compressAndGetFile(
      image.path,
      targetPath,
      quality: 50,
    );

    if (compressedImage == null) return null;

    // Prepare the request
    var request = http.MultipartRequest(
        'POST', Uri.parse('https://hoishailhadaapi.tokhon.com/upload'));

    request.files
        .add(await http.MultipartFile.fromPath('image', compressedImage.path));

    var response = await request.send();

    if (response.statusCode == 200) {
      EasyLoading.dismiss();
      var responseData = await response.stream.bytesToString();
      debugPrint('Response data: $responseData');
      return json.decode(responseData)["imageUrl"];
    } else {
      EasyLoading.dismiss();
      debugPrint('Failed to upload image. Status code: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    EasyLoading.dismiss();
    debugPrint('Error: $e');
    return null;
  }
}
