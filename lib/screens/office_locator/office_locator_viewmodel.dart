import 'package:stacked/stacked.dart';

import '../../models/office_locator_model.dart';
import '../../services/list_member_services.dart';

class OfficeLocatorViewModel extends BaseViewModel {
  List<DistributorLocator> officeList = [];
  List<DistributorLocator> filteredOfficeList = [];
  List<String> cityList = [];
  List<String> stateList = [];

  String _cityFilter = '';
  String _stateFilter = '';

  Future<void> initialise() async {
    setBusy(true);
    officeList = await ListItemServices().fetchOfficeList();
    filteredOfficeList = officeList;
    cityList = officeList
        .map((e) => e.city?.trim() ?? '')
        .where((city) => city.isNotEmpty)
        .toSet()
        .toList()
      ..sort(); // optional sorting

    stateList = officeList
        .map((e) => e.state?.trim() ?? '')
        .where((state) => state.isNotEmpty)
        .toSet()
        .toList()
      ..sort();
    setBusy(false);
    notifyListeners();
  }

  void filterByCity(String city) {
    _cityFilter = city.trim().toLowerCase();
    _applyFilters();
  }

  void filterByState(String state) {
    _stateFilter = state.trim().toLowerCase();
    _applyFilters();
  }

  void _applyFilters() {
    filteredOfficeList = officeList.where((item) {
      final cityMatch = _cityFilter.isEmpty ||
          (item.city?.toLowerCase().contains(_cityFilter) ?? false);
      final stateMatch = _stateFilter.isEmpty ||
          (item.state?.toLowerCase().contains(_stateFilter) ?? false);
      return cityMatch && stateMatch;
    }).toList();
    notifyListeners();
  }

  void clearFilters() {
    _cityFilter = '';
    _stateFilter = '';
    filteredOfficeList = officeList;
    notifyListeners();
  }

  // Optional: still keep this for generic text search (like name)
  void filterItems(String query) {
    if (query.isEmpty) {
      filteredOfficeList = officeList;
    } else {
      filteredOfficeList = officeList.where((item) {
        return item.name?.toLowerCase().contains(query.toLowerCase()) ?? false;
      }).toList();
    }
    notifyListeners();
  }
}
