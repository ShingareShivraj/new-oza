import 'package:oza/models/item_group.dart';
import 'package:oza/models/item_sub_group.dart';
import 'package:stacked/stacked.dart';

import '../../services/list_member_services.dart';

class ItemGroupViewModel extends BaseViewModel {
  List<ListItemGroup> itemGroupList = []; // Original list
  List<ListItemGroup> filteredItemGroupList = []; // Filtered list for search results

  Future<void> initialise(String mainGroup) async {
    // Your initialization code
    setBusy(true);
    itemGroupList = await ListItemServices().fetchItemGroupList(mainGroup);
    filteredItemGroupList = itemGroupList; // Start with the full list
  setBusy(false);
  }

  void filterItems(String query) {
    if (query.isEmpty) {
      filteredItemGroupList = itemGroupList;
    } else {
      filteredItemGroupList = itemGroupList
          .where((product) => product.itemGroup?.toLowerCase().contains(query.toLowerCase()) ?? false)
          .toList();
    }
    notifyListeners();
  }

  void clearSearch() {
    filteredItemGroupList = itemGroupList;
    notifyListeners();
  }
}
