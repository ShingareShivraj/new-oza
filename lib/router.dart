import 'package:oza/screens/cart/cart_screen.dart';
import 'package:oza/screens/company/company_screen.dart';
import 'package:oza/screens/enquiry/enquiry_screen.dart';
import 'package:oza/screens/item%20group/item_group_screen.dart';
import 'package:oza/screens/item_child_group/item_child_group_screen.dart';
import 'package:oza/screens/item_screen/item_screen.dart';
import 'package:oza/screens/item_subgroup/item_subgroup_screen.dart';
import 'package:oza/screens/notification/notification_screen.dart';
import 'package:oza/screens/office_locator/office_locator_screen.dart';
import 'package:oza/screens/splash_screen.dart';
import 'package:oza/themes/share_apk.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import 'screens/home_screen/home_screen.dart';
import 'screens/new_arrival/new_arrival_screen.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: SplashScreen, initial: true),
    MaterialRoute(page: HomeScreen),
    MaterialRoute(page: ItemGroupScreen),
    MaterialRoute(page: ItemSubGroupScreen),
    MaterialRoute(page: ItemChildGroupScreen),
    MaterialRoute(page: ItemScreen),
    MaterialRoute(page: FormScreen),
    MaterialRoute(page: CompanyInfoView),
    MaterialRoute(page: NotificationScreen),
    MaterialRoute(page: CartScreen),
    MaterialRoute(page: NewArrivalScreen),
    MaterialRoute(page: OfficeLocator),
    MaterialRoute(page: ShareApkButton)
  ],
  dependencies: [
    Singleton(classType: NavigationService),
  ],
)
class App {
  //empty class, will be filled after code generation
}
//// flutter pub run build_runner build --delete-conflicting-outputs
