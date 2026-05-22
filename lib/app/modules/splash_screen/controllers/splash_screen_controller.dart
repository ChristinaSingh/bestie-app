import 'dart:io';

import 'package:bestie/app/routes/app_pages.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/onboarding_flow_manager.dart';
import '../../../common/FirebaseMessagingService.dart';
import '../../../common/PushNotificationService.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';

class SplashScreenController extends GetxController {
  final count = 0.obs;

  var animate = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    Future.delayed(const Duration(milliseconds: 500), () {
      animate.value = true;
    });

    if (Platform.isAndroid) {
      await notificationSetup();
    } else {
      if (Platform.isIOS) {
        await setupInteractedMessage();
      }
    }

    manageSession();
  }

  Future<void> setupInteractedMessage() async {
    print('Push Notification for ios in foreground.......');
    // Get device token...
    PushNotificationService.getToken();
    // Get any messages which caused the application to open from
    // a terminated state.
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    // If the message also contains a data property with a "type" of "chat",
    // navigate to a chat screen
    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }

    // Also handle any interaction when the app is in the background via a
    // Stream listener
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }

  Future<void> _handleMessage(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    print('Notification pressed ios:-');
    print('Notification title:-${notification!.title}');
    print('Notification body:-${notification.body}');
    await Future.delayed(const Duration(seconds: 2, milliseconds: 500));
    Get.toNamed(Routes.NOTIFICATION_SCREEN);
  }

  void increment() => count.value++;

  void manageSession() async {
    await Future.delayed(const Duration(seconds: 2));

    final pendingRoute = await OnboardingFlowManager.getPendingRoute();
    if (pendingRoute.isNotEmpty) {
      final otpVerified = await OnboardingFlowManager.isSignupOtpVerified();
      final pendingData = await OnboardingFlowManager.getPendingData();
      if (!otpVerified) {
        final identifier =
            (pendingData[ApiKeyConstants.identifier] ?? '').toString().trim();
        if (identifier.isNotEmpty) {
          final countryRaw = (pendingData[ApiKeyConstants.countryCode] ?? '+91')
              .toString()
              .trim();
          final countryCode = identifier.contains('@')
              ? 'string'
              : (countryRaw.startsWith('+') ? countryRaw : '+$countryRaw');
          Get.offAllNamed(
            Routes.OTP_SCREEN,
            arguments: {
              ApiKeyConstants.identifier: identifier,
              ApiKeyConstants.countryCode: countryCode,
              ApiKeyConstants.otpFlow: ApiKeyConstants.otpFlowSignUp,
            },
          );
          return;
        }
      }
      Get.offAllNamed(pendingRoute, arguments: pendingData);
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(ApiKeyConstants.userId);

    if (userId != null && userId.isNotEmpty) {
      Get.offAllNamed(Routes.BOTTON_NAV_BAR);
      // Get.offAllNamed(Routes.CURRENT_LEVEL_SCREEN);
    } else {
      Get.offAllNamed(Routes.ONBOARDING_SCREEN);
    }
  }

  Future<void> notificationSetup() async {
    var initialzationSettingsAndroid =
        const AndroidInitializationSettings('@mipmap/ic_launcher');
    var initializationSettings =
        InitializationSettings(android: initialzationSettingsAndroid);
    flutterLocalNotificationsPlugin.initialize(initializationSettings);
    print('Push Notification for android in foreground.......');
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
          alert: true, badge: true, sound: true);
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel.id,
                channel.name,
                //   channel.description,
                color: Colors.white,
                // TODO add a proper drawable resource to android, for now using
                //      one that already exists in example app.
                icon: "@mipmap/ic_launcher",
              ),
            ));
      }
      print('Notification aaaaaaaaaaaaaaaaaaa ::::::::::::::::::::::');
      print(
          'Notification aaaaaaaaaaaaaaaaaaa :::::::::::::::::::::: ${notification!.title}');
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      print('Notification pressed:-');
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        print('Notification pressed:-');
        print('Notification pressed:-${notification.body!}');
        await Future.delayed(const Duration(seconds: 2, milliseconds: 500));
        Get.toNamed(Routes.NOTIFICATION_SCREEN);
      }
    });
    FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    PushNotificationService.getToken();
  }

  void sendNotification() {
    final MyLocalNotificationService localNotificationService =
        MyLocalNotificationService();
    localNotificationService.initializeSettings(Get.context!);
    // _localNotificationService.showSimpleNotification();
  }
}
