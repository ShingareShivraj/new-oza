import 'dart:convert';

import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

import '../../models/enquire.dart';
import '../../services/list_member_services.dart';

class ItemViewModel extends BaseViewModel {
  List<Item> itemList = [];  // Original list of items
  List<Item> filteredItems = [];  // Filtered list based on selected size
  String? selectedSize;
  List<String> sizeOptions = ['All'];  // Add 'All' as the default option
  List<Item> selectedItems = [];  // Filtered list based on selected size

  // Cart will store item name and quantity (double)
  Map<String, double> cart = {};

  // List for items not in SharedPreferences
  List<Item> newSelectedItems = [];
  // Filter items by size (All or specific size)
  void filterItemsBySize(String size) {
    selectedSize = size;
    if (size == 'All') {
      filteredItems = List.from(itemList);
    } else {
      filteredItems = itemList.where((item) => item.size.toString() == size).toList();
    }
    notifyListeners();
  }

  Future<void> initialise(String subGroup) async {
    setBusy(true);
    itemList = await ListItemServices().fetchItemList(subGroup);
    sizeOptions.addAll(await ListItemServices().fetchSizes(subGroup));  // Fetch sizes and add them
    sizeOptions = sizeOptions.toSet().toList();  // Ensure no duplicates
    filteredItems = List.from(itemList);
    await loadItems();
    notifyListeners();
    setBusy(false);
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
    Logger().i(itemsMap);
    // Update itemList with the loaded items
    for (var loadItem in loadedItems) {
      // Try to find the matching item in filteredItems list
      var originalItem = filteredItems.firstWhere(
            (item) => item.name == loadItem.name,
        orElse: () => Item(), // Return null if no item is found
      );

      // Check if the item was found and then update its qty
      if (originalItem != null) {
        originalItem.qty = loadItem.qty;
      } else {
        // Optionally handle the case where the item is not found
        print("Item not found: ${loadItem.name}");
      }
    }

    selectedItems.addAll(loadedItems.toList());
    Logger().i(selectedItems);

    notifyListeners(); // Initialize filtered list
  }
// Save the list of items to SharedPreferences
  Future<void> saveItems() async {
    final prefs = await SharedPreferences.getInstance();

    // Save the updated list of items to SharedPreferences
    Map<String, dynamic> itemsMap = {
      'items': selectedItems.map((item) => item.toJson()).toList(),
    };

    // Encode the map into a JSON string
    String itemsJson = jsonEncode(itemsMap);

    // Save the JSON string in SharedPreferences
    await prefs.setString('items', itemsJson);
    Logger().i(itemsJson);
  }

// Increase item quantity
  void increaseQuantity(int index) {
    // Get the current item from filteredItems
    var item = filteredItems[index];

    // Check the current quantity
    var currentQty = item.qty ?? 0;

    // Increase the quantity of the selected item by 1
    item.qty = currentQty + 1;

    // Check if the item already exists in selectedItems
    bool itemExists = false;
    for (var selectedItem in selectedItems) {
      if (selectedItem.name == item.name) {
        // If the item exists, update the quantity
        selectedItem.qty = (selectedItem.qty ?? 0) + 1;
        itemExists = true;
        break;
      }
    }

    // If the item does not exist, add it to selectedItems
    if (!itemExists) {
      selectedItems.add(item);
    }

    // Save the updated list of items
    saveItems();
    notifyListeners();
  }

// Decrease item quantity
  void decreaseQuantity(int index) {
    // Get the current item from filteredItems
    var item = filteredItems[index];

    // Check if the quantity is greater than 0
    if ((item.qty ?? 0) > 0) {
      var currentQty = item.qty ?? 0;

      // Decrease the quantity of the selected item by 1
      item.qty = currentQty - 1;

      // Check if the item exists in selectedItems and update the quantity
      bool itemExists = false;
      for (var selectedItem in selectedItems) {
        if (selectedItem.name == item.name) {
          // If the item exists, update the quantity
          selectedItem.qty = (selectedItem.qty ?? 0) - 1;
          itemExists = true;
          break;
        }
      }

      // If the item does not exist, add it to selectedItems
      if (!itemExists) {
        selectedItems.add(item);
      }

      // If the quantity becomes 0 or negative, remove the item from SharedPreferences
      if (item.qty! <= 0) {
        removeItemFromSharedPreferences(item.name ?? "");
      } else {
        // Save the updated list of items
        saveItems();
      }
      notifyListeners();
    }
  }

// Remove item from SharedPreferences if quantity is 0 or less
  Future<void> removeItemFromSharedPreferences(String itemCode) async {
    final prefs = await SharedPreferences.getInstance();
    final itemsData = prefs.getString('items') ?? '{"items":[]}'; // Default to empty list

    // Decode the JSON string into a map
    Map<String, dynamic> itemsMap = jsonDecode(itemsData);

    // Find the item with the specified itemCode and remove it from the list
    List<dynamic> itemsList = itemsMap['items'];
    itemsList.removeWhere((item) => item['name'] == itemCode);

    // Save the updated list back to SharedPreferences
    String updatedItemsJson = jsonEncode(itemsMap);
    await prefs.setString('items', updatedItemsJson);

    Logger().i('Removed item with itemCode: $itemCode');
  }


  // Update item quantity directly
  void updateQuantity(int index, double newQuantity) {
    newSelectedItems[index].qty = newQuantity;
    saveItems(); // Save items after updating quantity
    notifyListeners();
  }

}
