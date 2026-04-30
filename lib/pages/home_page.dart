import 'package:flutter/material.dart';
import 'package:notifyus_flutter/const/size_extensions.dart';
import 'package:notifyus_flutter/logger/app_logger.dart';
import 'package:notifyus_flutter/widget/custom_bottom_nav.dart';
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

final response = [
  {"title": "Home", "icon": "home", "color": "#2196F3"},
  {"title": "Perfil", "icon": "person", "color": "#4CAF50"},
  {"title": "Mood", "icon": "home", "color": "#2196F3"},
];

class _HomePageState extends State<HomePage> {
  int index = 0;
  final List<String> dropDownList = ['Opção 1', 'Opção 2', 'Opção 3'];
  String? selectedValue;
  late List<GridButtonItem> items;

  @override
  void initState() {
    super.initState();

    items = response.map((json) {
      return GridButtonItem(
        title: json['title']!,
        icon: json['icon']!,
        onTap: (item) {
          AppLogger.e('Clicou em: ${item.title}');
        },
        color: GridButtonItem.parseColor(json['color']!),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              DropdownButtonFormField<String>(
                initialValue: selectedValue,
                decoration: InputDecoration(
                  labelText: 'Room',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                ),
                items: dropDownList.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
              ),
              16.h,
              GridButtons(items: [...items]),
              50.h,
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: routes,
      ),
      floatingActionButton: CustomFAB(
        onCreate: (data) {
          setState(() {
            items.add(
              GridButtonItem(
                title: data['title']!,
                icon: data['icon']!,
                color: GridButtonItem.parseColor(data['color']!),
                onTap: (item) {
                  AppLogger.e('Enviando notificação: ${item.title}');
                  // aqui você pode chamar seu serviço de push depois
                },
              ),
            );
          });
        },
      ),
    );
  }
}
