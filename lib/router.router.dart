// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedNavigatorGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/material.dart' as _i12;
import 'package:flutter/material.dart';
import 'package:oza/models/enquire.dart' as _i13;
import 'package:oza/screens/cart/cart_screen.dart' as _i10;
import 'package:oza/screens/company/company_screen.dart' as _i8;
import 'package:oza/screens/enquiry/enquiry_screen.dart' as _i7;
import 'package:oza/screens/home_screen/home_screen.dart' as _i3;
import 'package:oza/screens/item%20group/item_group_screen.dart' as _i4;
import 'package:oza/screens/item_screen/item_screen.dart' as _i6;
import 'package:oza/screens/item_subgroup/item_subgroup_screen.dart' as _i5;
import 'package:oza/screens/new_arrival/new_arrival_screen.dart' as _i11;
import 'package:oza/screens/notification/notification_screen.dart' as _i9;
import 'package:oza/screens/splash_screen.dart' as _i2;
import 'package:stacked/stacked.dart' as _i1;
import 'package:stacked_services/stacked_services.dart' as _i14;

class Routes {
  static const splashScreen = '/';

  static const homeScreen = '/home-screen';

  static const itemGroupScreen = '/item-group-screen';

  static const itemSubGroupScreen = '/item-sub-group-screen';

  static const itemScreen = '/item-screen';

  static const formScreen = '/form-screen';

  static const companyInfoView = '/company-info-view';

  static const notificationScreen = '/notification-screen';

  static const cartScreen = '/cart-screen';

  static const newArrivalScreen = '/new-arrival-screen';

  static const all = <String>{
    splashScreen,
    homeScreen,
    itemGroupScreen,
    itemSubGroupScreen,
    itemScreen,
    formScreen,
    companyInfoView,
    notificationScreen,
    cartScreen,
    newArrivalScreen,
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
      Routes.itemScreen,
      page: _i6.ItemScreen,
    ),
    _i1.RouteDef(
      Routes.formScreen,
      page: _i7.FormScreen,
    ),
    _i1.RouteDef(
      Routes.companyInfoView,
      page: _i8.CompanyInfoView,
    ),
    _i1.RouteDef(
      Routes.notificationScreen,
      page: _i9.NotificationScreen,
    ),
    _i1.RouteDef(
      Routes.cartScreen,
      page: _i10.CartScreen,
    ),
    _i1.RouteDef(
      Routes.newArrivalScreen,
      page: _i11.NewArrivalScreen,
    ),
  ];

  final _pagesMap = <Type, _i1.StackedRouteFactory>{
    _i2.SplashScreen: (data) {
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => const _i2.SplashScreen(),
        settings: data,
      );
    },
    _i3.HomeScreen: (data) {
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => const _i3.HomeScreen(),
        settings: data,
      );
    },
    _i4.ItemGroupScreen: (data) {
      final args = data.getArgs<ItemGroupScreenArguments>(nullOk: false);
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) =>
            _i4.ItemGroupScreen(key: args.key, mainGroup: args.mainGroup),
        settings: data,
      );
    },
    _i5.ItemSubGroupScreen: (data) {
      final args = data.getArgs<ItemSubGroupScreenArguments>(nullOk: false);
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) =>
            _i5.ItemSubGroupScreen(key: args.key, itemGroup: args.itemGroup),
        settings: data,
      );
    },
    _i6.ItemScreen: (data) {
      final args = data.getArgs<ItemScreenArguments>(nullOk: false);
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => _i6.ItemScreen(
            key: args.key, subGroup: args.subGroup, imageUrl: args.imageUrl),
        settings: data,
      );
    },
    _i7.FormScreen: (data) {
      final args = data.getArgs<FormScreenArguments>(nullOk: false);
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => _i7.FormScreen(key: args.key, items: args.items),
        settings: data,
      );
    },
    _i8.CompanyInfoView: (data) {
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => const _i8.CompanyInfoView(),
        settings: data,
      );
    },
    _i9.NotificationScreen: (data) {
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => const _i9.NotificationScreen(),
        settings: data,
      );
    },
    _i10.CartScreen: (data) {
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => const _i10.CartScreen(),
        settings: data,
      );
    },
    _i11.NewArrivalScreen: (data) {
      return _i12.MaterialPageRoute<dynamic>(
        builder: (context) => const _i11.NewArrivalScreen(),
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

  final _i12.Key? key;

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
  });

  final _i12.Key? key;

  final String itemGroup;

  @override
  String toString() {
    return '{"key": "$key", "itemGroup": "$itemGroup"}';
  }

  @override
  bool operator ==(covariant ItemSubGroupScreenArguments other) {
    if (identical(this, other)) return true;
    return other.key == key && other.itemGroup == itemGroup;
  }

  @override
  int get hashCode {
    return key.hashCode ^ itemGroup.hashCode;
  }
}

class ItemScreenArguments {
  const ItemScreenArguments({
    this.key,
    required this.subGroup,
    required this.imageUrl,
  });

  final _i12.Key? key;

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

  final _i12.Key? key;

  final List<_i13.Item> items;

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

extension NavigatorStateExtension on _i14.NavigationService {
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
    _i12.Key? key,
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
    _i12.Key? key,
    required String itemGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.itemSubGroupScreen,
        arguments: ItemSubGroupScreenArguments(key: key, itemGroup: itemGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToItemScreen({
    _i12.Key? key,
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
    _i12.Key? key,
    required List<_i13.Item> items,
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
    _i12.Key? key,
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
    _i12.Key? key,
    required String itemGroup,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.itemSubGroupScreen,
        arguments: ItemSubGroupScreenArguments(key: key, itemGroup: itemGroup),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithItemScreen({
    _i12.Key? key,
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
    _i12.Key? key,
    required List<_i13.Item> items,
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
}
