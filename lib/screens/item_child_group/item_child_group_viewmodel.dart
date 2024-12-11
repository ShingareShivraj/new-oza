import 'package:logger/logger.dart';
import 'package:stacked/stacked.dart';

import '../../models/item_child_group.dart';
import '../../services/list_member_services.dart';

class ItemChildGroupViewModel extends BaseViewModel {
  List<ListItemChildGroup> itemChildGroupList = []; // Original list
  List<ListItemChildGroup> filteredItemChildGroupList =
      []; // Filtered list for search results

  Future<void> initialise(String group, String mainGroup) async {
    // Your initialization code

    setBusy(true);
    itemChildGroupList =
        await ListItemServices().fetchItemChildGroupList(group, mainGroup);
    Logger().i(itemChildGroupList);
    filteredItemChildGroupList = itemChildGroupList; // Start with the full list
    setBusy(false);
  }

  void filterItems(String query) {
    if (query.isEmpty) {
      filteredItemChildGroupList = itemChildGroupList;
    } else {
      filteredItemChildGroupList = itemChildGroupList
          .where((product) =>
              product.childGroup?.toLowerCase().contains(query.toLowerCase()) ??
              false)
          .toList();
    }
    notifyListeners();
  }

  void clearSearch() {
    filteredItemChildGroupList = itemChildGroupList;
    notifyListeners();
  }
}
