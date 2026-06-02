import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
class NotificationItem {
  final String title;
  final String message;
  final String adminName;
  final DateTime timestamp;
  bool isRead; // خاصية جديدة لتحديد ما إذا تم قراءة الإشعار أم لا

  NotificationItem({
    required this.title,
    required this.message,
    required this.adminName,
    required this.timestamp,
    this.isRead = false, // تعيين القيمة الافتراضية إلى false

  });
}

class Notifications {
  // قائمة للإشعارات (يمكنك إضافة إشعارات جديدة إليها عند الحاجة)
  static List<NotificationItem> _notifications = [];

  // تابع لإضافة إشعار جديد إلى القائمة
  static void showSuccessNotification(String title, String message, {required String adminName}) {
    _notifications.add(
      NotificationItem(
        title: title,
        message: message,
        adminName: adminName,
        timestamp: DateTime.now(),
      ),
    );
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  // تابع لاسترجاع جميع الإشعارات
  static List<NotificationItem> getNotifications() {
    return _notifications;
  }

  // تابع لتنسيق الوقت والتاريخ
  static String formatDateTime(DateTime dateTime) {
    return '${dateTime.year}-${dateTime.month}-${dateTime.day} ${dateTime.hour}:${dateTime.minute}';
  }
}
