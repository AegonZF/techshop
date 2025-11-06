import 'package:donut_app_8sc/utils/product_tile.dart';
import 'package:flutter/material.dart';

class MouseTab extends StatelessWidget {
  const MouseTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de mouse disponibles
    final List<Map<String, dynamic>> mice = [
      {
        'name': 'Logitech MX Master 3',
        'price': '99',
        'color': Colors.grey,
        'icon': Icons.mouse,
        'brand': 'Logitech',
      },
      {
        'name': 'Razer DeathAdder',
        'price': '69',
        'color': Colors.green,
        'icon': Icons.mouse,
        'brand': 'Razer',
      },
      {
        'name': 'Corsair Dark Core',
        'price': '89',
        'color': Colors.yellow,
        'icon': Icons.mouse,
        'brand': 'Corsair',
      },
      {
        'name': 'SteelSeries Rival',
        'price': '79',
        'color': Colors.orange,
        'icon': Icons.mouse,
        'brand': 'SteelSeries',
      },
      {
        'name': 'Logitech G Pro',
        'price': '129',
        'color': Colors.blue,
        'icon': Icons.mouse,
        'brand': 'Logitech',
      },
      {
        'name': 'HyperX Pulsefire',
        'price': '49',
        'color': Colors.red,
        'icon': Icons.mouse,
        'brand': 'HyperX',
      },
      {
        'name': 'Apple Magic Mouse',
        'price': '79',
        'color': Colors.blueGrey,
        'icon': Icons.mouse,
        'brand': 'Apple',
      },
      {
        'name': 'Microsoft Sculpt',
        'price': '59',
        'color': Colors.indigo,
        'icon': Icons.mouse,
        'brand': 'Microsoft',
      },
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
      ),
      itemCount: mice.length,
      itemBuilder: (context, index) {
        return ProductTile(
          productName: mice[index]['name'],
          productPrice: mice[index]['price'],
          productColor: mice[index]['color'],
          productIcon: mice[index]['icon'],
          productBrand: mice[index]['brand'],
        );
      },
    );
  }
}
