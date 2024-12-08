import 'package:oza/models/notification.dart';
import 'package:stacked/stacked.dart';

import '../../services/list_member_services.dart';

class NotificationViewModel extends BaseViewModel{
  List<Notification> notification=[];

  Future<void> initialise() async {
    setBusy(true);
    notification = await ListItemServices().fetchNotificationList();
    notifyListeners();
    setBusy(false);
  }
}