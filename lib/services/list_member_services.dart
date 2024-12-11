import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:logger/logger.dart';
import 'package:oza/models/item_sub_group.dart';
import 'package:oza/models/main_group.dart';

import '../constants.dart';
import '../models/enquire.dart';
import '../models/item_child_group.dart';
import '../models/item_group.dart';
import '../models/notification.dart';
import '../models/office_locator_model.dart';

class ListItemServices {
  Future<bool> addOrder(MobileAppEnquire enquiry) async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.create_quotation',
        options: Options(
          method: 'POST',
        ),
        data: enquiry.toJson(),
      );

      if (response.statusCode == 200) {
        Fluttertoast.showToast(msg: "Enquiry Submitted successfully");
        return true;
      } else {
        Fluttertoast.showToast(msg: "UNABLE TO update Order!");
        return false;
      }
    } on DioException catch (e) {
      Fluttertoast.showToast(
        gravity: ToastGravity.BOTTOM,
        msg:
            'Error: ${e.response?.data["exception"].toString().split(":").elementAt(1).trim()} ',
        textColor: const Color(0xFFFFFFFF),
        backgroundColor: const Color(0xFFBA1A1A),
      );
      Logger().e(e.response?.data["exception"]
          .toString()
          .split(":")
          .elementAt(1)
          .trim());
      Logger().e(e.response?.data.toString());
    }
    return false;
  }

  Future<List<Item>> fetchItemList(String subGroup) async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_app_item_list?subGroup=$subGroup',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<Item> caneList = List.from(jsonData['data'])
            .map<Item>((data) => Item.fromJson(data))
            .toList();
        Logger().i(jsonData);
        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e.response?.data);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<List<DistributorLocator>> fetchOfficeList() async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/resource/Distributor Locator?fields=["*"]',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<DistributorLocator> caneList = List.from(jsonData['data'])
            .map<DistributorLocator>(
                (data) => DistributorLocator.fromJson(data))
            .toList();
        Logger().i(jsonData);
        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e.response?.data);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<String> uploadDocs(File? file) async {
    if (file == null) {
      return "";
    }
    try {
      FormData data = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          file.path,
          filename: generateUniqueFileName(file),
        ),
      });
      var dio = Dio();
      var response = await dio.request(
        apiUploadFilePost,
        options: Options(
          method: 'POST',
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        Logger().i(json.encode(response.data));
        String jsonString = json.encode(response.data);
        Map<String, dynamic> jsonResponse = json.decode(jsonString);
        String fileUrl = jsonResponse["message"]["file_url"];
        return fileUrl;
      } else {
        Logger().i(response.statusMessage);
      }
    } catch (e) {
      Logger().e(e);
    }

    // Add a return statement to handle the case where the function completes normally
    return ""; // or throw an error if you prefer
  }

  Future<List<Item>> fetchNewArrivalItemList() async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_new_arrival_item_list',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<Item> caneList = List.from(jsonData['data'])
            .map<Item>((data) => Item.fromJson(data))
            .toList();

        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e.response?.data);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<List<ListItemSubGroup>> fetchSubGroupList(
      String childGroup, String? group, String? mainGroup) async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_app_item_subgroup_list?childGroup=$childGroup&itemGroup=$group&mainGroup=$mainGroup',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<ListItemSubGroup> caneList = List.from(jsonData['data'])
            .map<ListItemSubGroup>((data) => ListItemSubGroup.fromJson(data))
            .toList();

        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e.response?.data);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<List<Notification>> fetchNotificationList() async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_customer_list',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<Notification> caneList = List.from(jsonData['data'])
            .map<Notification>((data) => Notification.fromJson(data))
            .toList();
        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<List<ListMainGroup>> fetchMainGroupList() async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_app_main_group_list',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<ListMainGroup> caneList = List.from(jsonData['data'])
            .map<ListMainGroup>((data) => ListMainGroup.fromJson(data))
            .toList();
        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<List<ListItemGroup>> fetchItemGroupList(String group) async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_app_item_group_list?mainGroup=$group',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<ListItemGroup> caneList = List.from(jsonData['data'])
            .map<ListItemGroup>((data) => ListItemGroup.fromJson(data))
            .toList();
        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<List<ListItemChildGroup>> fetchItemChildGroupList(
      String group, String mainGroup) async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_app_item_child_group_list?group=$group&mainGroup=$mainGroup',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getToken()},
        ),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(json.encode(response.data));
        List<ListItemChildGroup> caneList = List.from(jsonData['data'])
            .map<ListItemChildGroup>(
                (data) => ListItemChildGroup.fromJson(data))
            .toList();
        return caneList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Members");
        return [];
      }
    } on DioException catch (e) {
      Logger().e(e.response?.data);
      Fluttertoast.showToast(msg: e.response?.data['exception']);
      return [];
    }
  }

  Future<List<String>> fetchSizes(String group) async {
    try {
      var dio = Dio();
      var response = await dio.request(
        '$baseurl/api/method/ozamobile.mobile_env.quotation.get_app_size_item_list?subGroup=$group',
        options: Options(
          method: 'GET',
          // headers: {'Authorization': await getTocken()},
        ),
      );

      if (response.statusCode == 200) {
        var jsonData = json.encode(response.data);
        Map<String, dynamic> jsonDataMap = json.decode(jsonData);
        List<dynamic> dataList = jsonDataMap["data"];

        List<String> namesList =
            dataList.map((item) => item["size"].toString()).toList();

        return namesList;
      } else {
        Fluttertoast.showToast(msg: "Unable to fetch Customer");
        return [];
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Unauthorized Customer!");
      return [];
    }
  }
}
