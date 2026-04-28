import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:eazifly_student/core/enums/storage_enum.dart';
import 'package:eazifly_student/core/routes/paths.dart';
import 'package:eazifly_student/core/routes/router.dart';
import 'package:eazifly_student/domain/entities/notification/get_latest_notifications_entities.dart';
import 'package:eazifly_student/firebase_options.dart';
import 'package:eazifly_student/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly_student/presentation/controller/home_notification/home_notification_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_storage/get_storage.dart';

class NotificationConstants {
  static const String highImportanceChannelId = 'high_importance_channel';
  static const String highImportanceChannelName =
      'High Importance Notifications';
  static const String highImportanceChannelDescription =
      'This channel is used for important notifications.';
  static const String androidIcon = '@mipmap/ic_launcher';

  static const String chatNotificationType = 'chat';
  static const String reportNotificationType = 'session_report';
  static const String sessionReminderType = 'session_reminder';
  static const String sessionRescheduledType = 'session_rescheduled';
  static const String generalNotificationType = 'general';

  static const String chatIdKey = 'chat_id';
  static const String typeKey = 'notification_type';
  static const String sessionIdKey = 'session_id';
  static const String programIdKey = 'program_id';
  static const String reportIdKey = 'report_id';
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await NotificationService.instance.setupFlutterNotifications();
  await NotificationService.instance.showNotification(message);
}

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  bool _isFlutterLocalNotificationsInitialized = false;
  late FirebaseMessaging _messaging;

  HomeNotificationCubit? _notificationCubit;

  void setCubit(HomeNotificationCubit cubit) {
    _notificationCubit = cubit;
  }

  ChatsCubit? _chatsCubit;

  void setChatsCubit(ChatsCubit cubit) {
    _chatsCubit = cubit;
  }

  Future<void> initializeFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    _messaging = FirebaseMessaging.instance;
  }

  Future<String?> getFcmToken() async {
    String? token = '';
    try {
      token = await _messaging.getToken();
      await _saveFcmTokenToStorage(token);
    } catch (error) {
      log(error.toString());
    }
    return token;
  }

  Future<void> initialize() async {
    await initializeFirebase();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    final permissionSettings = await _requestNotificationPermission();

    if (_areNotificationsEnabled(permissionSettings)) {
      await _setupMessageHandlers();
      await getFcmToken();
    } else {
      log('Notification permissions not granted - skipping setup');
    }
  }

  Future<NotificationSettings> _requestNotificationPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
      announcement: false,
      carPlay: false,
      criticalAlert: false,
    );

    log('Notification permission status: ${settings.authorizationStatus}');

    switch (settings.authorizationStatus) {
      case AuthorizationStatus.authorized:
        log('User granted notification permissions');
        break;
      case AuthorizationStatus.denied:
        log('User denied notification permissions');
        break;
      case AuthorizationStatus.notDetermined:
        log('User has not determined notification permissions');
        break;
      case AuthorizationStatus.provisional:
        log('User granted provisional notification permissions');
        break;
    }

    return settings;
  }

  Future<void> setupFlutterNotifications() async {
    if (_isFlutterLocalNotificationsInitialized) {
      return;
    }

    await _createAndroidNotificationChannel();
    await _initializeLocalNotifications();
    _isFlutterLocalNotificationsInitialized = true;
  }

  Future<void> showNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (_shouldShowNotification(notification, android)) {
      await _displayLocalNotification(notification!, message);
    }
  }

  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);

    await _handleInitialMessage();
  }

  void _handleForegroundMessage(RemoteMessage message) {
    _logNotificationData(message);
    showNotification(message);
    _processChatNotification(message);
    _processGeneralNotification(message);
  }

  void _handleBackgroundMessage(RemoteMessage message) {
    _logNotificationData(message);
    _handleNotificationNavigation(message.data);
  }

  Future<void> _saveFcmTokenToStorage(String? token) async {
    await GetStorage().write(StorageEnum.fcmToken.name, token);
  }

  Future<void> _createAndroidNotificationChannel() async {
    const channel = AndroidNotificationChannel(
      NotificationConstants.highImportanceChannelId,
      NotificationConstants.highImportanceChannelName,
      description: NotificationConstants.highImportanceChannelDescription,
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  Future<void> _initializeLocalNotifications() async {
    const initializationSettingsAndroid = AndroidInitializationSettings(
      NotificationConstants.androidIcon,
    );

    final initializationSettingsDarwin = DarwinInitializationSettings();

    final initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) async {
        log('Local notification clicked: ${details.payload}');
        if (details.payload != null && details.payload!.isNotEmpty) {
          try {
            final data = jsonDecode(details.payload!) as Map<String, dynamic>;
            _handleNotificationNavigation(data);
          } catch (e) {
            log('Failed to parse notification payload: $e');
          }
        }
      },
    );
  }

  bool _shouldShowNotification(
    RemoteNotification? notification,
    AndroidNotification? android,
  ) {
    return notification != null && android != null;
  }

  Future<void> _displayLocalNotification(
    RemoteNotification notification,
    RemoteMessage message,
  ) async {
    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      _buildNotificationDetails(),
      payload: jsonEncode(message.data),
    );
  }

  NotificationDetails _buildNotificationDetails() {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationConstants.highImportanceChannelId,
        NotificationConstants.highImportanceChannelName,
        channelDescription:
            NotificationConstants.highImportanceChannelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: NotificationConstants.androidIcon,
        showWhen: true,
        when: DateTime.now().millisecondsSinceEpoch,
        autoCancel: true,
        ongoing: false,
        usesChronometer: false,
        showProgress: false,

        styleInformation: const DefaultStyleInformation(true, true),
        category: AndroidNotificationCategory.message,
        visibility: NotificationVisibility.public,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        threadIdentifier: 'default',
      ),
    );
  }

  Future<void> _handleInitialMessage() async {
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _logNotificationData(initialMessage);
      _handleNotificationNavigation(initialMessage.data);
    }
  }

  void _handleNotificationNavigation(Map<String, dynamic> data) {
    final String? type = data[NotificationConstants.typeKey] as String?;
    log('Handling notification navigation for type: $type');

    if (type == null) {
      log('Notification type is null, cannot navigate');
      return;
    }

    try {
      switch (type) {
        case NotificationConstants.chatNotificationType:
          {
            final chatId = data[NotificationConstants.chatIdKey]?.toString();
            if (chatId == null || chatId.isEmpty) {
              log('Chat ID is missing or empty');
              return;
            }
            log('Navigating to chat screen with chat_id: $chatId');
            navKey.currentState?.pushNamed(
              RoutePaths.dmViewPath,
              arguments: {NotificationConstants.chatIdKey: chatId},
            );
          }
          break;

        case NotificationConstants.sessionReminderType:
        case NotificationConstants.sessionRescheduledType:
          {
            final entityId = data[NotificationConstants.programIdKey]
                ?.toString();
            if (entityId == null || entityId.isEmpty) {
              log('Entity ID is missing or empty');
              return;
            }
            log('Navigating to lecture screen with entity_id: $entityId');
            navKey.currentState?.pushNamed(
              RoutePaths.lectureView,
              arguments: {'programId': entityId},
            );
          }
          break;

        case NotificationConstants.reportNotificationType:
          {
            final entityId = data[NotificationConstants.reportIdKey]
                ?.toString();
            if (entityId == null || entityId.isEmpty) {
              log('Report entity ID is missing or empty');
              return;
            }
            log('Navigating to report screen with entity_id: $entityId');
            navKey.currentState?.pushNamed(
              RoutePaths.lectureReportView,
              arguments: {'report_id': entityId},
            );
          }
          break;

        case NotificationConstants.generalNotificationType:
          log('General notification - no navigation needed');
          break;

        default:
          log('Unknown notification type: $type - no navigation needed');
          break;
      }
    } catch (e, stack) {
      log('Error during notification navigation: $e');
      log('Stack trace: $stack');
    }
  }

  void _logNotificationData(RemoteMessage message) {
    log("this is notification${message.data.toString()}");
    log("${message.data[NotificationConstants.typeKey]}");
    log("${message.data[NotificationConstants.chatIdKey]}");
    log("${message.data[NotificationConstants.chatIdKey] is String}");
  }

  void _processChatNotification(RemoteMessage message) {
    if (_isChatNotification(message)) {
      log("Get message From Notif Service");
      final chatId = message.data[NotificationConstants.chatIdKey];
      log("id in notif ${message.data[NotificationConstants.chatIdKey]}");
      _chatsCubit?.hasMore = true;
      _chatsCubit?.getMessages(
        chatId: chatId,
        isInitial: true,
        showLoader: false,
      );
    }
  }

  void _processGeneralNotification(RemoteMessage message) {
    final notification = GetLatestNotificationDatumEntities(
      id: DateTime.now().millisecondsSinceEpoch,
      title: message.notification?.title ?? '',
      message: message.notification?.body ?? '',
      read: false,
      type: message.data['type'] ?? 'info',
    );

    _notificationCubit?.addRealTimeNotification(notification);
  }

  bool _isChatNotification(RemoteMessage message) {
    return message.data[NotificationConstants.typeKey] ==
        NotificationConstants.chatNotificationType;
  }

  void _navigateToChatScreen(RemoteMessage message) {
    final String chatId = message.data[NotificationConstants.chatIdKey];

    log("navigating");
    navKey.currentState?.pushNamed(
      RoutePaths.dmViewPath,
      arguments: {NotificationConstants.chatIdKey: chatId},
    );
  }

  bool _areNotificationsEnabled(NotificationSettings settings) {
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }
}
