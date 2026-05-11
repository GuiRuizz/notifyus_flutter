import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_picker/image_picker.dart';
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
      backgroundColor: Colors.blue[400],
      onPressed: () => _openModal(context),
      tooltip: 'Criar novo trigger',
      child: const Icon(Icons.add, color: Colors.white),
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
  final descriptionController = TextEditingController();
  final urlController = TextEditingController();
  File? selectedImage;
  final ImagePicker picker = ImagePicker();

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

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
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
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Digite sua mensagem...",
                labelText: "Título",
                prefixIcon: const Icon(Icons.message_outlined),
                filled: true,
                fillColor: Colors.grey.shade100,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),

            12.h,

            ColorPicker(
              pickerColor: pickerColor,
              onColorChanged: changeColor,
              portraitOnly: true,
            ),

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

            16.h,

            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Digite sua mensagem...",
                labelText: "Descrição",
                prefixIcon: const Icon(Icons.message_outlined),
                filled: true,
                fillColor: Colors.grey.shade100,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),

            12.h,

            //TODO: Remover depois e deixa somente o do próprio celular, quando tiver um banco
            TextField(
              controller: urlController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Cole sua URL",
                labelText: "URL",
                prefixIcon: const Icon(Icons.message_outlined),
                filled: true,
                fillColor: Colors.grey.shade100,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),

            // GestureDetector(
            //   onTap: pickImage,
            //   child: Container(
            //     height: 120,
            //     width: double.infinity,
            //     decoration: BoxDecoration(
            //       border: Border.all(color: Colors.grey),
            //       borderRadius: BorderRadius.circular(12),
            //     ),
            //     child: selectedImage == null
            //         ? const Column(
            //             mainAxisAlignment: MainAxisAlignment.center,
            //             children: [
            //               Icon(Icons.image),
            //               Text('Selecionar imagem da galeria'),
            //             ],
            //           )
            //         : ClipRRect(
            //             borderRadius: BorderRadius.circular(12),
            //             child: Image.file(selectedImage!, fit: BoxFit.cover),
            //           ),
            //   ),
            // ),
            20.h,

            ElevatedButton(
              onPressed: () {
                // Certifique-se de que o Navigator está devolvendo todos os campos
                Navigator.pop(context, {
                  "title": titleController.text,
                  "description": descriptionController.text, // Adicionado
                  "icon": selectedIcon,
                  "color": colorToHex(pickerColor),
                  "imagePath": urlController.text, // Adicionado
                });
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(
                  double.infinity,
                  50,
                ), // Dica: Deixa o botão largo e mais bonito
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Salvar'),
            ),
            20.h,
          ],
        ),
      ),
    );
  }
}
