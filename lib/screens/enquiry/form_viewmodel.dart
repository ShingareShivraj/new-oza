import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';
import '../../models/enquire.dart';
import '../../router.router.dart';
import '../../services/list_member_services.dart';

class EnquiryFormViewModel extends BaseViewModel {

bool res=false;

  MobileAppEnquire enquire= MobileAppEnquire();
  final formKey = GlobalKey<FormState>();
  void initialise(List<Item> items) {
    enquire.state='Maharashtra';
    enquire.items=items;
    // Initialization logic here
  }

Future<void> removeItemFromSharedPreferences(String? name) async {
  final prefs = await SharedPreferences.getInstance();
  final itemsData = prefs.getString('items') ?? '{"items":[]}'; // Default to empty list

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


  Future<void> submitForm(BuildContext context) async {
    // Handle form submission

    res= await  ListItemServices().addOrder(enquire);
    if(res){
      for (var i in  enquire.items!){
        removeItemFromSharedPreferences(i.name);}
      if(context.mounted){
        Navigator.popUntil(context, (route) => route.settings.name == Routes.homeScreen);
      }
    }
   // You can add validation and submit logic here
  }
}
