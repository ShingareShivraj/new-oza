// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedNavigatorGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/material.dart' as _i15;
import 'package:flutter/material.dart';
import 'package:oza/models/enquire.dart' as _i16;
import 'package:oza/screens/cart/cart_screen.dart' as _i11;
import 'package:oza/screens/company/company_screen.dart' as _i9;
import 'package:oza/screens/enquiry/enquiry_screen.dart' as _i8;
import 'package:oza/screens/home_screen/home_screen.dart' as _i3;
import 'package:oza/screens/item%20group/item_group_screen.dart' as _i4;
import 'package:oza/screens/item_child_group/item_child_group_screen.dart'
    as _i6;
import 'package:oza/screens/item_screen/item_screen.dart' as _i7;
import 'package:oza/screens/item_subgroup/item_subgroup_screen.dart' as _i5;
import 'package:oza/screens/new_arrival/new_arrival_screen.dart' as _i12;
import 'package:oza/screens/notification/notification_screen.dart' as _i10;
import 'package:oza/screens/office_locator/office_locator_screen.dart' as _i13;
import 'package:oza/screens/splash_screen.dart' as _i2;
import 'package:oza/themes/share_apk.dart' as _i14;
import 'package:stacked/stacked.dart' as _i1;
import 'package:stacked_services/stacked_services.dart' as _i17;

class Routes {
  static const splashScreen = '/';

  static const homeScreen = '/home-screen';

  static const itemGroupScreen = '/item-group-screen';

  static const itemSubGroupScreen = '/item-sub-group-screen';

  static const itemChildGroupScreen = '/item-child-group-screen';

  static const itemScreen = '/item-screen';

  static const formScreen = '/form-screen';

  static const companyInfoView = '/company-info-view';

  static const notificationScreen = '/notification-screen';

  static const cartScreen = '/cart-screen';

  static const newArrivalScreen = '/new-arrival-screen';

  static const officeLocator = '/office-locator';

  static const shareApkButton = '/share-apk-button';

  static const all = <String>{
    splashScreen,
    homeScreen,
    itemGroupScreen,
    itemSubGroupScreen,
    itemChildGroupScreen,
    itemScreen,
    formScreen,
    companyInfoView,
    notificationScreen,
    cartScreen,
    newArrivalScreen,
    officeLocator,
    shareApkButton,
  };
}

class StackedRouter extends _i1.RouterBase {
  final _routes = <_i1.RouteDef>[
    _i1.RouteDef(
      Routes.splashScreen,
      page: _i2.SplashScreen,
    ),
    _i1.RouteDef(
      Routes.homeScreen,
      page: _i3.HomeScreen,
    ),
    _i1.RouteDef(
      Routes.itemGroupScreen,
      page: _i4.ItemGroupScreen,
    ),
    _i1.RouteDef(
      Routes.itemSubGroupScreen,
      page: _i5.ItemSubGroupScreen,
    ),
    _i1.RouteDef(
      Routes.itemChildGroupScreen,
      page: _i6.ItemChildGroupScreen,
    ),
    _i1.RouteDef(
      Routes.itemScreen,
      page: _i7.ItemScreen,
    ),
    _i1.RouteDef(
      Routes.formScreen,
      page: _i8.FormScreen,
    ),
    _i1.RouteDef(
      Routes.companyInfoView,
      page: _i9.CompanyInfoView,
    ),
    _i1.RouteDef(
      Routes.notificationScreen,
      page: _i10.NotificationScreen,
    ),
    _i1.RouteDef(
      Routes.cartScreen,
      page: _i11.CartScreen,
    ),
    _i1.RouteDef(
      Routes.newArrivalScreen,
      page: _i12.NewArrivalScreen,
    ),
    _i1.RouteDef(
      Routes.officeLocator,
      page: _i13.OfficeLocator,
    ),
    _i1.RouteDef(
      Routes.shareApkButton,
      page: _i14.ShareApkButton,
    ),
  ];

  final _pagesMap = <Type, _i1.StackedRouteFactory>{
    _i2.SplashScreen: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i2.SplashScreen(),
        settings: data,
      );
    },
    _i3.HomeScreen: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i3.HomeScreen(),
        settings: data,
      );
    },
    _i4.ItemGroupScreen: (data) {
      final args = data.getArgs<ItemGroupScreenArguments>(nullOk: false);
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) =>
            _i4.ItemGroupScreen(key: args.key, mainGroup: args.mainGroup),
        settings: data,
      );
    },
    _i5.ItemSubGroupScreen: (data) {
      final args = data.getArgs<ItemSubGroupScreenArguments>(nullOk: false);
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => _i5.ItemSubGroupScreen(
            key: args.key,
            itemGroup: args.itemGroup,
            mainGroup: args.mainGroup,
            childGroup: args.childGroup),
        settings: data,
      );
    },
    _i6.ItemChildGroupScreen: (data) {
      final args = data.getArgs<ItemChildGroupScreenArguments>(nullOk: false);
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => _i6.ItemChildGroupScreen(
            key: args.key,
            itemGroup: args.itemGroup,
            mainGroup: args.mainGroup),
        settings: data,
      );
    },
    _i7.ItemScreen: (data) {
      final args = data.getArgs<ItemScreenArguments>(nullOk: false);
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => _i7.ItemScreen(
            key: args.key, subGroup: args.subGroup, imageUrl: args.imageUrl),
        settings: data,
      );
    },
    _i8.FormScreen: (data) {
      final args = data.getArgs<FormScreenArguments>(nullOk: false);
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => _i8.FormScreen(key: args.key, items: args.items),
        settings: data,
      );
    },
    _i9.CompanyInfoView: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i9.CompanyInfoView(),
        settings: data,
      );
    },
    _i10.NotificationScreen: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i10.NotificationScreen(),
        settings: data,
      );
    },
    _i11.CartScreen: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i11.CartScreen(),
        settings: data,
      );
    },
    _i12.NewArrivalScreen: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i12.NewArrivalScreen(),
        settings: data,
      );
    },
    _i13.OfficeLocator: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i13.OfficeLocator(),
        settings: data,
      );
    },
    _i14.ShareApkButton: (data) {
      return _i15.MaterialPageRoute<dynamic>(
        builder: (context) => const _i14.ShareApkButton(),
        settings: data,
      );
    },
  };

  @override
  List<_i1.RouteDef> get routes => _routes;

  @override
  Map<Type, _i1.StackedRouteFactory> get pagesMap => _pagesMap;
}

class ItemGroupScreenArguments {
  const ItemGroupScreenArguments({
    this.key,
    required this.mainGroup,
  });

  final _i15.Key? key;

  final String mainGroup;

  @override
  String toString() {
    return '{"key": "$key", "mainGroup": "$mainGroup"}';
  }

  @override
  bool operator ==(covariant ItemGroupScreenArguments other) {
    if (identical(this, other)) return true;
    return other.key == key && other.mainGroup == mainGroup;
  }

  @override
  int get hashCode {
    return key.hashCode ^ mainGroup.hashCode;
  }
}

class ItemSubGroupScreenArguments {
  const ItemSubGroupScreenArguments({
    this.key,
    required this.itemGroup,
    required this.mainGroup,
    required this.childGroup,
  });

  final _i15.Key? key;

  final String itemGroup;

  final String mainGroup;

  final String childGroup;

  @override
  String toString() {
    return '{"key": "$key", "itemGroup": "$itemGroup", "mainGroup": "$mainGroup", "childGroup": "$childGroup"}';
  }

  @override
  bool operator ==(covariant ItemSubGroupScreenArguments other) {
    if (identical(this, other)) return true;
    return other.key == key &&
        other.itemGroup == itemGroup &&
        other.mainGroup == mainGroup &&
        other.childGroup == childGroup;
  }

  @override
  int get hashCode {
    return key.hashCode ^
        itemGroup.hashCode ^
        mainGroup.hashCode ^
        childGroup.hashCode;
  }
}

class ItemChildGroupScreenArguments {
  const ItemChildGroupScreenArguments({
    this.key,
    required this.itemGroup,
    required this.mainGroup,
  });

  final _i15.Key? key;

  final String itemGroup;

  final String mainGroup;

  @override
  String toString() {
    return '{"key": "$key", "itemGroup": "$itemGroup", "mainGroup": "$mainGroup"}';
  }

  @override
  bool operator ==(covariant ItemChildGroupScreenArguments other) {
    if (identical(this, other)) return true;
    return other.key == key &&
        other.itemGroup == itemGroup &&
        other.mainGroup == mainGroup;
  }

  @override
  int get hashCode {
    return key.hashCode ^ itemGroup.hashCode ^ mainGroup.hashCode;
  }
}

class ItemScreenArguments {
  const ItemScreenArguments({
    this.key,
    required this.subGroup,
    required this.imageUrl,
  });

  final _i15.Key? key;

  final String subGroup;

  final String imageUrl;

  @override
  String toString() {
    return '{"key": "$key", "subGroup": "$subGroup", "imageUrl": "$imageUrl"}';
  }

  @override
  bool operator ==(covariant ItemScreenArguments other) {
    if (identical(this, other)) return true;
    return other.key == key &&
        other.subGroup == subGroup &&
        other.imageUrl == imageUrl;
  }

  @override
  int get hashCode {
    return key.hashCode ^ subGroup.hashCode ^ imageUrl.hashCode;
  }
}

class FormScreenArguments {
  const FormScreenArguments({
    this.key,
    required this.items,
  });

  final _i15.Key? key;

  final List<_i16.Item> items;

  @override
  String toString() {
    return '{"key": "$key", "items": "$items"}';
  }

  @override
  bool operator ==(covariant FormScreenArguments other) {
    if (identical(this, other)) return true;
    return other.key == key && other.items == items;
  }

  @override
  int get hashCode {
    return key.hashCode ^ items.hashCode;
  }
}

extension NavigatorStateExtension on _i17.NavigationService {
  Future<dynamic> navigateToSplashScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.splashScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToHomeScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.homeScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToItemGroupScreen({
    _i15.Key? key,
    required String mainGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.itemGroupScreen,
        arguments: ItemGroupScreenArguments(key: key, mainGroup: mainGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToItemSubGroupScreen({
    _i15.Key? key,
    required String itemGroup,
    required String mainGroup,
    required String childGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.itemSubGroupScreen,
        arguments: ItemSubGroupScreenArguments(
            key: key,
            itemGroup: itemGroup,
            mainGroup: mainGroup,
            childGroup: childGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToItemChildGroupScreen({
    _i15.Key? key,
    required String itemGroup,
    required String mainGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.itemChildGroupScreen,
        arguments: ItemChildGroupScreenArguments(
            key: key, itemGroup: itemGroup, mainGroup: mainGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToItemScreen({
    _i15.Key? key,
    required String subGroup,
    required String imageUrl,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.itemScreen,
        arguments: ItemScreenArguments(
            key: key, subGroup: subGroup, imageUrl: imageUrl),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToFormScreen({
    _i15.Key? key,
    required List<_i16.Item> items,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.formScreen,
        arguments: FormScreenArguments(key: key, items: items),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToCompanyInfoView([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.companyInfoView,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToNotificationScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.notificationScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToCartScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.cartScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToNewArrivalScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.newArrivalScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToOfficeLocator([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.officeLocator,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToShareApkButton([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.shareApkButton,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithSplashScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.splashScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithHomeScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.homeScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithItemGroupScreen({
    _i15.Key? key,
    required String mainGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.itemGroupScreen,
        arguments: ItemGroupScreenArguments(key: key, mainGroup: mainGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithItemSubGroupScreen({
    _i15.Key? key,
    required String itemGroup,
    required String mainGroup,
    required String childGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.itemSubGroupScreen,
        arguments: ItemSubGroupScreenArguments(
            key: key,
            itemGroup: itemGroup,
            mainGroup: mainGroup,
            childGroup: childGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithItemChildGroupScreen({
    _i15.Key? key,
    required String itemGroup,
    required String mainGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.itemChildGroupScreen,
        arguments: ItemChildGroupScreenArguments(
            key: key, itemGroup: itemGroup, mainGroup: mainGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithItemScreen({
    _i15.Key? key,
    required String subGroup,
    required String imageUrl,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.itemScreen,
        arguments: ItemScreenArguments(
            key: key, subGroup: subGroup, imageUrl: imageUrl),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithFormScreen({
    _i15.Key? key,
    required List<_i16.Item> items,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.formScreen,
        arguments: FormScreenArguments(key: key, items: items),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithCompanyInfoView([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.companyInfoView,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithNotificationScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.notificationScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithCartScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.cartScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithNewArrivalScreen([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.newArrivalScreen,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithOfficeLocator([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.officeLocator,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithShareApkButton([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.shareApkButton,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }
}
