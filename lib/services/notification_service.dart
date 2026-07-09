import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService{
  final FlutterLocalNotificationsPlugin plugin=FlutterLocalNotificationsPlugin();

  Future<void> initialize()async{
    const android=AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const settings=InitializationSettings(
      android:android,
    );

    await plugin.initialize(
      settings,
    );
  }

  Future<void> showSimpleNotification(
      String title,
      String body,
      )async{

    const androidDetails=AndroidNotificationDetails(
      'circle_jastip',
      'Circle Jastip Notification',
      channelDescription:
      'Notifikasi aplikasi Circle Jastip ITS',
      importance:Importance.high,
      priority:Priority.high,
    );

    const details=NotificationDetails(
      android:androidDetails,
    );

    await plugin.show(
      DateTime.now()
          .millisecondsSinceEpoch
          .remainder(100000),
      title,
      body,
      details,
    );
  }

  Future<void> orderNotification()async{
    await showSimpleNotification(
      "Pesanan Baru 📦",
      "Ada customer baru melakukan order",
    );
  }

  Future<void> paymentNotification()async{
    await showSimpleNotification(
      "Pembayaran Masuk 💳",
      "Customer mengirim bukti pembayaran",
    );
  }

  Future<void> chatNotification(
      String sender,
      )async{
    await showSimpleNotification(
      "Pesan Baru 💬",
      "$sender mengirim pesan",
    );
  }
}