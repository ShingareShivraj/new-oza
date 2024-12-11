import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:shared_preferences/shared_preferences.dart';


String apiroleprofile ='$baseurl/api/resource/Role Profile';
String apimember = '$baseurl/api/resource/Employee Master';
String apilistmember = '$baseurl/api/resource/Tour Partner?fields=["first_name","last_name","name"]';
getHeight(context) => (MediaQuery.of(context).size.height);
getWidth(context) => (MediaQuery.of(context).size.width);
String apiUploadFilePost = '$baseurl/api/method/upload_file';

const baseurl="https://erp.ozagroupindia.com";
///functions
Future<String> getToken() async {
  final Future<SharedPreferences> prefs0 = SharedPreferences.getInstance();
  final SharedPreferences prefs = await prefs0;
  String? apiSecret = prefs.getString("api_secret") ?? "";
  String? apiKey = prefs.getString("api_key") ?? "";
  String formattedString = 'token $apiKey:$apiSecret';
  return formattedString;
}

Future<String> getUrl() async {
  final Future<SharedPreferences> prefs0 = SharedPreferences.getInstance();
  final SharedPreferences prefs = await prefs0;
  String? url = prefs.getString("url") ?? "";
  return url;
}


String generateUniqueFileName(File file) {
  String originalFileName = file.path.split('/').last;
  String extension = originalFileName.split('.').last;
  String uniqueId = DateTime.now().millisecondsSinceEpoch.toString();
  String uniqueFileName = '$uniqueId.$extension';
  return uniqueFileName;
}

bool isImage(File file) {
  List<String> imageExtensions = ['.png', '.jpg', '.jpeg', '.gif', '.bmp'];
  String extension = file.path.split('.').last.toLowerCase();
  return imageExtensions.contains(extension);
}

bool isPDF(File file) {
  String extension = file.path.split('.').last.toLowerCase();
  return extension == '.pdf';
}

Future<File?> compressFile(File file) async {
  // Get the file path.
  final filePath = file.path;
  // Get the file extension.
  final fileExtension = filePath.split('.').last;
  // Create a new file name with the extension "_compressed".
  final compressedFileName =
  filePath.replaceAll(fileExtension, '_compressed.$fileExtension');
  var result = await FlutterImageCompress.compressAndGetFile(
    file.path,
    compressedFileName,
    quality: 60,
    // rotate: 180,
  );
  return fileFromXFile(result ?? XFile(""));
}

// Convert an XFile object to a File object.
File fileFromXFile(XFile xfile) {
  // Get the file path.
  final filePath = xfile.path;
  // Create a File object.
  final file = File(filePath);
  return file;
}
