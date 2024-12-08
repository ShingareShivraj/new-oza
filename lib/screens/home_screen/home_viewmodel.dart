import 'package:oza/models/main_group.dart';
import 'package:stacked/stacked.dart';

import '../../services/list_member_services.dart';

class HomeViewModel extends BaseViewModel{

List<ListMainGroup> mainGroup=[];

void initialise() async {
  setBusy(true);
  mainGroup = await ListItemServices().fetchMainGroupList();
  setBusy(false);
}

List<String> carouselImages = [
  'assets/images/product1.jpeg', // Replace with your actual image URLs
  'assets/images/product2.jpeg',
  'assets/images/product3.jpeg',
  'assets/images/product4.jpeg',
];

int currentCarouselIndex = 0;

void updateCarouselIndex(int index) {
  currentCarouselIndex = index;
  notifyListeners();
}

}