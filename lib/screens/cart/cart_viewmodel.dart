import 'dart:convert'; // Add import for JSON encoding/decoding
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:stacked/stacked.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/enquire.dart';
import '../../router.router.dart';

class CartViewModel extends BaseViewModel {
  List<Item> itemList = [];
  List<Item> filteredItems = [];
  List<Item> selectedItems = [];
  bool isSelectionMode = false;

  void toggleSelection(Item leadName) {
    if (selectedItems.contains(leadName)) {
      selectedItems.remove(leadName);
    } else {
      selectedItems.add(leadName);
    }
    notifyListeners();
  }
  // List of Items
 // Map of item names and their quantities

void sendEnquiry(
    BuildContext context
    ){
  Navigator.pushNamed(context,Routes.formScreen,arguments: FormScreenArguments(items:selectedItems));

}
  // Load items from SharedPreferences
  Future<void> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final itemsData = prefs.getString('items') ?? '{"items":[]}'; // Default to empty list

    // Decode the JSON string into a map
    Map<String, dynamic> itemsMap = jsonDecode(itemsData);

    // Convert the "items" part of the map into a list of Item objects
    List<Item> loadedItems = (itemsMap['items'] as List).map((itemData) {
      return Item.fromJson(itemData);
    }).toList();

    // Update itemList with the loaded items
    itemList = loadedItems;
    filteredItems = List.from(itemList);
notifyListeners();
// Initialize filtered list
  }

  // Save the list of items to SharedPreferences
  Future<void> saveItems() async {
    final prefs = await SharedPreferences.getInstance();

    // Convert the list of items into a map that contains the key "items"
    Map<String, dynamic> itemsMap = {
      'items': filteredItems.map((item) => item.toJson()).toList(),
    };

    // Encode the map into a JSON string
    String itemsJson = jsonEncode(itemsMap);
    // Save the JSON string in SharedPreferences
    await prefs.setString('items', itemsJson);
    notifyListeners();

  }

  // Increase item quantity
  void increaseQuantity(int index) {
    filteredItems[index].qty = (filteredItems[index].qty ?? 0) + 1;
    saveItems(); // Save items after updating quantity
    notifyListeners();
  }


  void deleteQuantity(int index) async {
    filteredItems.removeAt(index);
    removeItemFromSharedPreferences(filteredItems[index].name);
    notifyListeners();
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

  // Decrease item quantity
  void decreaseQuantity(int index) {
    if ((filteredItems[index].qty ?? 0) > 0) {
      filteredItems[index].qty = filteredItems[index].qty! - 1;
      saveItems(); // Save items after updating quantity
      notifyListeners();
    }
  }



  void selectAllLeads() {
    if (selectedItems.length == filteredItems.length) {
      selectedItems.clear();
    } else {
      selectedItems = filteredItems.map((lead) => lead).toList();
    }
    notifyListeners();
  }

  void exitSelectionMode() {
    isSelectionMode = false;
    selectedItems.clear();
    notifyListeners();
  }


  // Update item quantity directly

}
