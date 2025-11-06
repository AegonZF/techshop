import 'package:donut_app_8sc/utils/product_tile.dart';
import 'package:flutter/material.dart';

class KeyboardTab extends StatelessWidget {
  const KeyboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de teclados disponibles
    final List<Map<String, dynamic>> keyboards = [
      {
        'name': 'Logitech MX Keys',
        'price': '99',
        'color': Colors.grey,
        'icon': Icons.keyboard,
        'brand': 'Logitech',
      },
      {
        'name': 'Razer BlackWidow',
        'price': '139',
        'color': Colors.green,
        'icon': Icons.keyboard,
        'brand': 'Razer',
      },
      {
        'name': 'Corsair K95',
        'price': '199',
        'color': Colors.yellow,
        'icon': Icons.keyboard,
        'brand': 'Corsair',
      },
      {
        'name': 'HyperX Alloy',
        'price': '89',
        'color': Colors.red,
        'icon': Icons.keyboard,
        'brand': 'HyperX',
      },
      {
        'name': 'SteelSeries Apex',
        'price': '149',
        'color': Colors.orange,
        'icon': Icons.keyboard,
        'brand': 'SteelSeries',
      },
      {
        'name': 'Apple Magic Keyboard',
        'price': '129',
        'color': Colors.blueGrey,
        'icon': Icons.keyboard,
        'brand': 'Apple',
      },
      {
        'name': 'Keychron K8',
        'price': '79',
        'color': Colors.blue,
        'icon': Icons.keyboard,
        'brand': 'Keychron',
      },
      {
        'name': 'Microsoft Sculpt',
        'price': '69',
        'color': Colors.indigo,
        'icon': Icons.keyboard,
        'brand': 'Microsoft',
      },
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
      ),
      itemCount: keyboards.length,
      itemBuilder: (context, index) {
        return ProductTile(
          productName: keyboards[index]['name'],
          productPrice: keyboards[index]['price'],
          productColor: keyboards[index]['color'],
          productIcon: keyboards[index]['icon'],
          productBrand: keyboards[index]['brand'],
        );
      },
    );
  }
}
