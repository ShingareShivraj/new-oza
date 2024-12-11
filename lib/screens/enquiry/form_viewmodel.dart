import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../models/enquire.dart';
import '../../router.locator.dart';
import '../../router.router.dart';
import '../../services/list_member_services.dart';

class EnquiryFormViewModel extends BaseViewModel {
  bool res = false;

  MobileAppEnquire enquire = MobileAppEnquire();
  final formKey = GlobalKey<FormState>();
  void initialise(List<Item> items) {
    enquire.state = 'Maharashtra';
    enquire.items = items;
    // Initialization logic here
  }

  Future<void> removeItemFromSharedPreferences(String? name) async {
    final prefs = await SharedPreferences.getInstance();
    final itemsData =
        prefs.getString('items') ?? '{"items":[]}'; // Default to empty list

    // Decode the JSON string into a map
    Map<String, dynamic> itemsMap = jsonDecode(itemsData);

    // Find the item with the specified itemCode and remove it from the list
    List<dynamic> itemsList = itemsMap['items'];
    itemsList.removeWhere((item) => item['name'] == name);

    // Save the updated list back to SharedPreferences
    String updatedItemsJson = jsonEncode(itemsMap);
    await prefs.setString('items', updatedItemsJson);

    Logger().i('Removed item with itemCode: $updatedItemsJson');
  }

  Future<void> selectPdf() async {
    try {
      // Show file picker to select a file
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: false, // You can allow multiple files if needed
        type: FileType.custom, // To pick a PDF or any custom file type
        allowedExtensions: ['pdf'], // Specify allowed file extensions
      );

      // Handle the case where no file was selected
      if (result == null) {
        return;
      }

      // Get the selected file (PlatformFile)
      final file = result.files.single;
      if (file.path == null) {
        // File path is required, handle it accordingly
        throw Exception('No file path provided');
      }

      // Optional: If you need to use XFile, convert PlatformFile to XFile
      File xfile = File(file.path!);

      // Set loading state (busy indicator)
      setBusy(true);

      // Upload the compressed file to the server (assuming the upload service is correct)
      String aadharUrl = await ListItemServices().uploadDocs(xfile);

      // Save the uploaded file URL in your model
      enquire.attachment = aadharUrl;

      // End the loading state and notify listeners
      setBusy(false);
      notifyListeners();
    } catch (e) {
      // Handle any errors
      Logger().e(e);
      Fluttertoast.showToast(
        msg: 'Error while picking a file or uploading: $e',
      );
    }
  }

  final _navigationService = locator<NavigationService>();

  Future<void> submitForm() async {
    final res = await ListItemServices().addOrder(enquire);

    if (res) {
      for (var i in enquire.items!) {
        removeItemFromSharedPreferences(i.name);
      }

      // ✅ First return true to the caller (drawer is waiting for this)
      _navigationService.back(result: true);

      // ✅ Then navigate to home screen
      await Future.delayed(
          Duration(milliseconds: 100)); // small delay just in case
      _navigationService.clearStackAndShow(Routes.homeScreen);
    } else {
      // Optionally show error
    }
  }
}
