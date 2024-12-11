import 'package:oza/models/item_sub_group.dart';
import 'package:stacked/stacked.dart';

import '../../services/list_member_services.dart';

class ItemSubGroupViewModel extends BaseViewModel {
  List<ListItemSubGroup> itemSubGroupList =
      []; // Replace with your actual data type
  List<ListItemSubGroup> filteredItemSubGroupList =
      []; // This will hold the filtered results

  Future<void> initialise(
      String childGroup, String itemGroup, String mainGroup) async {
    // Load data and set itemSubGroupList
    print(childGroup);
    print(itemGroup);
    print(mainGroup);

    setBusy(true);
    itemSubGroupList = await ListItemServices()
        .fetchSubGroupList(childGroup, itemGroup, mainGroup);
    filteredItemSubGroupList = itemSubGroupList; // Initialize filtered list
    notifyListeners();
    setBusy(false);
  }

  void filterItems(String query) {
    if (query.isEmpty) {
      filteredItemSubGroupList = itemSubGroupList; // Reset to original list
    } else {
      filteredItemSubGroupList = itemSubGroupList.where((item) {
        return item.subGroup?.toLowerCase().contains(query.toLowerCase()) ??
            false;
      }).toList();
    }
    notifyListeners(); // Update UI
  }

  void clearSearch() {
    filteredItemSubGroupList = itemSubGroupList; // Reset to original list
    notifyListeners(); // Update UI
  }
}
