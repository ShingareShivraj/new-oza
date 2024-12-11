import 'package:oza/models/enquire.dart';
import 'package:oza/models/item_sub_group.dart';
import 'package:stacked/stacked.dart';

import '../../services/list_member_services.dart';

class NewArrivalViewModel extends BaseViewModel {
  List<Item> itemSubGroupList = []; // Replace with your actual data type
  List<Item> filteredItemSubGroupList = []; // This will hold the filtered results

  Future<void> initialise() async {
    // Load data and set itemSubGroupList
    setBusy(true);
    itemSubGroupList = await ListItemServices().fetchNewArrivalItemList();
    filteredItemSubGroupList = itemSubGroupList; // Initialize filtered list
    notifyListeners();
    setBusy(false);
  }

  void filterItems(String query) {
    if (query.isEmpty) {
      filteredItemSubGroupList = itemSubGroupList; // Reset to original list
    } else {
      filteredItemSubGroupList = itemSubGroupList.where((item) {
        return item.itemName?.toLowerCase().contains(query.toLowerCase()) ?? false;
      }).toList();
    }
    notifyListeners(); // Update UI
  }

  void clearSearch() {
    filteredItemSubGroupList = itemSubGroupList; // Reset to original list
    notifyListeners(); // Update UI
  }
}
