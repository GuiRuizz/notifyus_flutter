import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:notifyus_flutter/const/available_icons.dart';
import 'package:notifyus_flutter/const/size_extensions.dart';

class CustomFAB extends StatelessWidget {
  final Function(Map<String, String>) onCreate;

  const CustomFAB({super.key, required this.onCreate});

  void _openModal(BuildContext context) async {
    final result = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _CreateItemModal(),
    );

    if (result != null) {
      onCreate(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: Colors.white.withAlpha(70),
      onPressed: () => _openModal(context),
      tooltip: 'Criar novo trigger',
      child: const Icon(Icons.add, color: Colors.blueGrey),
    );
  }
}

class _CreateItemModal extends StatefulWidget {
  const _CreateItemModal();

  @override
  State<_CreateItemModal> createState() => _CreateItemModalState();
}

class _CreateItemModalState extends State<_CreateItemModal> {
  final titleController = TextEditingController();
  final colorController = TextEditingController();

  String selectedIcon = 'home';

  Color pickerColor = Color(0xff443a49);
  Color currentColor = Color(0xff443a49);

  // ValueChanged<Color> callback
  void changeColor(Color color) {
    setState(() => pickerColor = color);
  }

  String colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).substring(2)}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Novo Trigger',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            16.h,

            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Título'),
            ),

            12.h,

            ColorPicker(pickerColor: pickerColor, onColorChanged: changeColor),

            12.h,

            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: availableIcons.entries.map((entry) {
                  final isSelected = selectedIcon == entry.key;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIcon = entry.key;
                      });
                    },
                    child: Container(
                      width: 70,
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.blue.withAlpha(40)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? Colors.blue
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Icon(
                        entry.value,
                        size: 28,
                        color: isSelected ? Colors.blue : Colors.black,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  "title": titleController.text,
                  "icon": selectedIcon,
                  "color": colorToHex(pickerColor),
                });
              },
              child: const Text('Salvar'),
            ),

            16.h,
          ],
        ),
      ),
    );
  }
}
