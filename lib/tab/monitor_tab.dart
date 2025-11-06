import 'package:donut_app_8sc/utils/product_tile.dart';
import 'package:flutter/material.dart';

class MonitorTab extends StatelessWidget {
  const MonitorTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de monitores disponibles
    final List<Map<String, dynamic>> monitors = [
      {
        'name': 'Dell UltraSharp 27"',
        'price': '499',
        'color': Colors.blue,
        'icon': Icons.monitor,
        'brand': 'Dell',
      },
      {
        'name': 'LG 34" UltraWide',
        'price': '699',
        'color': Colors.red,
        'icon': Icons.monitor,
        'brand': 'LG',
      },
      {
        'name': 'Samsung 32" 4K',
        'price': '599',
        'color': Colors.cyan,
        'icon': Icons.monitor,
        'brand': 'Samsung',
      },
      {
        'name': 'ASUS ROG 27" 144Hz',
        'price': '449',
        'color': Colors.deepOrange,
        'icon': Icons.monitor,
        'brand': 'ASUS',
      },
      {
        'name': 'BenQ 24" Designer',
        'price': '399',
        'color': Colors.brown,
        'icon': Icons.monitor,
        'brand': 'BenQ',
      },
      {
        'name': 'HP 27" IPS',
        'price': '299',
        'color': Colors.teal,
        'icon': Icons.monitor,
        'brand': 'HP',
      },
      {
        'name': 'Acer 24" Gaming',
        'price': '349',
        'color': Colors.green,
        'icon': Icons.monitor,
        'brand': 'Acer',
      },
      {
        'name': 'AOC 27" Curved',
        'price': '379',
        'color': Colors.purple,
        'icon': Icons.monitor,
        'brand': 'AOC',
      },
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
      ),
      itemCount: monitors.length,
      itemBuilder: (context, index) {
        return ProductTile(
          productName: monitors[index]['name'],
          productPrice: monitors[index]['price'],
          productColor: monitors[index]['color'],
          productIcon: monitors[index]['icon'],
          productBrand: monitors[index]['brand'],
        );
      },
    );
  }
}
