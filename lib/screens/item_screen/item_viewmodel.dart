import 'dart:convert';

import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

import '../../models/enquire.dart';
import '../../services/list_member_services.dart';

class ItemViewModel extends BaseViewModel {
  List<Item> itemList = []; // Original list of items
  List<Item> filteredItems = []; // Filtered list based on selected size
  String? selectedSize;
  List<String> sizeOptions = ['All']; // Add 'All' as the default option
  List<Item> selectedItems = []; // Filtered list based on selected size
  String? groupName;
  // Cart will store item name and quantity (double)
  Map<String, double> cart = {};
  Set<Item> selectedItemNames = {};
  // List for items not in SharedPreferences
  List<Item> newSelectedItems = [];
  // Filter items by size (All or specific size)

  void filterItemsBySize(String size) {
    selectedSize = size;
    if (size == 'All') {
      filteredItems = List.from(itemList);
    } else {
      filteredItems =
          itemList.where((item) => item.size.toString() == size).toList();
    }
    notifyListeners();
  }

  Future<void> initialise(String subGroup) async {
    setBusy(true);
    itemList = await ListItemServices().fetchItemList(subGroup);
    sizeOptions.addAll(await ListItemServices().fetchSizes(subGroup));

    // Ensure itemList is not empty before accessing its first element
    if (itemList.isNotEmpty) {
      groupName = itemList.first.subGroup ?? "";
    } else {
      groupName = ""; // Default to empty string if the list is empty
    }
    Logger().i(groupName);
    sizeOptions = sizeOptions.toSet().toList(); // Ensure no duplicates
    filteredItems = List.from(itemList);
    await loadItems();
    notifyListeners();
    setBusy(false);
  }

  // Load items from SharedPreferences
  Future<void> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final itemsData = prefs.getString('items') ?? '{"items":[]}';

    // Decode the JSON string into a map
    Map<String, dynamic> itemsMap = jsonDecode(itemsData);

    // Convert to List<Item>
    List<Item> loadedItems = (itemsMap['items'] as List).map((itemData) {
      return Item.fromJson(itemData);
    }).toList();
    Logger().i("Loaded from SharedPreferences: $loadedItems");
    // Clear selectedItems to avoid duplication
    selectedItems.clear();
    for (var loadedItem in loadedItems) {
      // Match by itemCode instead of name (more reliable)
      var matchIndex = filteredItems.indexWhere(
        (item) => item.name == loadedItem.name,
      );
      if (matchIndex != -1) {
        // Update selection state and qty in your filtered list
        filteredItems[matchIndex].qty = loadedItem.qty;
        filteredItems[matchIndex].selected = loadedItem.qty! > 0 ? true : false;
      } else {
        print("Item not found in filtered list: ${loadedItem.itemCode}");
      }
      // Add to selectedItems list
      selectedItems.add(loadedItem);
    }

    notifyListeners();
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

  void updateQuantity(int index, double qty) {
    // Get the current item from filteredItems
    var item = filteredItems[index];

    // Update the item's quantity with the new value provided
    item.qty = qty;

    // Check if the item exists in selectedItems and update the quantity
    bool itemExists = false;
    for (var selectedItem in selectedItems) {
      if (selectedItem.name == item.name) {
        // If the item exists, update the quantity
        selectedItem.qty = qty;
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

    // Notify listeners to update the UI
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

  void toggleItemSelection(int index, bool selected, double qty) {
    var item = filteredItems[index];

    item.selected = selected; // << THIS LINE IS REQUIRED

    if (selected) {
      item.qty = qty;
      if (!selectedItems.any((e) => e.name == item.name)) {
        selectedItems.add(item);
      }
      selectedItemNames.add(item);
    } else {
      selectedItems.removeWhere((e) => e.name == item.name);
      selectedItemNames.remove(item);
      removeItemFromSharedPreferences(item.name ?? "");
    }

    saveItems();
    notifyListeners();
  }

  void removeItemFromSharedPreferences(String itemCode) async {
    final prefs = await SharedPreferences.getInstance();
    String? itemsJson = prefs.getString('items');

    if (itemsJson != null) {
      Map<String, dynamic> itemsMap = jsonDecode(itemsJson);
      List<dynamic> itemList = itemsMap['items'] ?? [];
      itemList.removeWhere((item) => item['name'] == itemCode);
      itemsMap['items'] = itemList;
      await prefs.setString('items', jsonEncode(itemsMap));
      notifyListeners();
    }
  }

// Remove item from SharedPreferences if quantity is 0 or less
//   Future<void> removeItemFromSharedPreferences(String itemCode) async {
//     final prefs = await SharedPreferences.getInstance();
//     final itemsData =
//         prefs.getString('items') ?? '{"items":[]}'; // Default to empty list
//
//     // Decode the JSON string into a map
//     Map<String, dynamic> itemsMap = jsonDecode(itemsData);
//
//     // Find the item with the specified itemCode and remove it from the list
//     List<dynamic> itemsList = itemsMap['items'];
//     itemsList.removeWhere((item) => item['name'] == itemCode);
//
//     // Save the updated list back to SharedPreferences
//     String updatedItemsJson = jsonEncode(itemsMap);
//     await prefs.setString('items', updatedItemsJson);
//
//     Logger().i('Removed item with itemCode: $itemCode');
//   }
}
