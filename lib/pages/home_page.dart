import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:notifyus_flutter/api/send_push.dart';
import 'package:notifyus_flutter/const/get_plataform.dart';
import 'package:notifyus_flutter/const/size_extensions.dart';
import 'package:notifyus_flutter/env.dart';
import 'package:notifyus_flutter/logger/app_logger.dart';
import 'package:notifyus_flutter/widget/grid_buttons.dart';

import '../widget/custom_fab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

final List<BottomNavigationBarItem> routes = [
  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
  BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
  BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Config'),
];

final response = [];

class _HomePageState extends State<HomePage> {
  int index = 0;
  final List<String> dropDownList = ['Opção 1', 'Opção 2', 'Opção 3'];
  String? selectedValue;
  late List<GridButtonItem> items;

  Future<void> setupPush() async {
    final messaging = FirebaseMessaging.instance;

    final permission = await messaging.requestPermission();

    AppLogger.i('Permissão: ${permission.authorizationStatus}');

    String? token;

    try {
      if (kIsWeb) {
        token = await messaging.getToken(vapidKey: Env.vapidKey);
      } else {
        token = await messaging.getToken();
      }

      if (token == null) {
        AppLogger.e('Token não gerado');
        return;
      }

      final dio = Dio();

      await dio.post(
        '${Env.baseUrl}/register-device',
        data: {"token": token, "platform": getPlatformName()},
      );

      AppLogger.i('TOKEN: $token');

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        AppLogger.i('Push recebido: ${message.notification?.title}');
      });
    } catch (e) {
      AppLogger.e('Erro ao configurar push: $e');
    }
  }

  @override
  void initState() {
    super.initState();

    setupPush();

    items = response.map((json) {
      return GridButtonItem(
        title: json['title']!,
        icon: json['icon']!,
        onTap: (item) {
          AppLogger.i('Clicou em: ${item.title}');
        },
        color: GridButtonItem.parseColor(json['color']!),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                GridButtons(items: [...items]),
                50.h,
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: CustomFAB(
        onCreate: (data) {
          setState(() {
            items.add(
              GridButtonItem(
                title: data['title']!,
                icon: data['icon']!,
                color: GridButtonItem.parseColor(data['color']!),
                imagePath: data['imagePath'],
                description: data['description'],
                onTap: (item) async {
                  AppLogger.i('Enviando notificação: ${item.title}');
                  AppLogger.i('Cor ${data['color']}');
                  AppLogger.i('File path ${item.imagePath}');
                  AppLogger.i('Description: ${item.description}');

                  await PushService.sendPush(
                    title: item.title,
                    body: item.description,
                    imageUrl: item.imagePath, // aqui
                    color: data['color'], // string hex
                  );
                },
              ),
            );
          });
        },
      ),
    );
  }
}
