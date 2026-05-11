import 'package:flutter/material.dart';
import 'package:notifyus_flutter/const/available_icons.dart';

class GridButtons extends StatelessWidget {
  final List<GridButtonItem> items;

  const GridButtons({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final limitedItems = items.take(10).toList();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: limitedItems.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.02, // 👈 AQUI
      ),
      itemBuilder: (context, index) {
        final item = limitedItems[index];

        return Material(
          color: item.color,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => item.onTap!(item),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.iconData, color: Colors.white, size: 40),
                const SizedBox(height: 10),
                Text(item.title, style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class GridButtonItem {
  final String title;
  final String icon;
  final Color color;
  final String? imagePath;
  final String? description;
  final Function(GridButtonItem) onTap;

  GridButtonItem({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
    this.description,
    this.imagePath,
  });

  IconData get iconData {
    return availableIcons[icon] ?? Icons.help;
  }

  /// helper pra converter HEX → Color
  static Color parseColor(String hex) {
    final buffer = StringBuffer();
    if (hex.length == 6 || hex.length == 7) buffer.write('ff');
    buffer.write(hex.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
