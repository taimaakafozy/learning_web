// import 'package:flutter/material.dart';
import 'noti.dart'; // تأكد من استيراد NotificationItem

class Notifications {
  static List<NotificationItem> _notifications = [];

  static void showSuccessNotification(String title, String message, {required String adminName}) {
    _notifications.add(
      NotificationItem(
        title: title,
        message: message,
        adminName: adminName,
        timestamp: DateTime.now(),
      ),
    );
    // هنا يمكن إضافة منطق لإعلام الواجهة بتحديث الإشعارات
  }

  static List<NotificationItem> getNotifications() {
    return _notifications;
  }

  static String formatDateTime(DateTime dateTime) {
    return '${dateTime.year}-${dateTime.month}-${dateTime.day} ${dateTime.hour}:${dateTime.minute}';
  }
}
