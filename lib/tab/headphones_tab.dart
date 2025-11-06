import 'package:donut_app_8sc/utils/product_tile.dart';
import 'package:flutter/material.dart';

class HeadphonesTab extends StatelessWidget {
  const HeadphonesTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de audífonos disponibles
    final List<Map<String, dynamic>> headphones = [
      {
        'name': 'Sony WH-1000XM5',
        'price': '399',
        'color': Colors.blueGrey,
        'icon': Icons.headphones,
        'brand': 'Sony',
      },
      {
        'name': 'Bose QuietComfort',
        'price': '349',
        'color': Colors.brown,
        'icon': Icons.headphones,
        'brand': 'Bose',
      },
      {
        'name': 'AirPods Max',
        'price': '549',
        'color': Colors.grey,
        'icon': Icons.headset,
        'brand': 'Apple',
      },
      {
        'name': 'SteelSeries Arctis',
        'price': '179',
        'color': Colors.orange,
        'icon': Icons.headset,
        'brand': 'SteelSeries',
      },
      {
        'name': 'Razer Kraken',
        'price': '79',
        'color': Colors.green,
        'icon': Icons.headset,
        'brand': 'Razer',
      },
      {
        'name': 'HyperX Cloud II',
        'price': '99',
        'color': Colors.red,
        'icon': Icons.headset,
        'brand': 'HyperX',
      },
      {
        'name': 'Logitech G733',
        'price': '129',
        'color': Colors.blue,
        'icon': Icons.headset,
        'brand': 'Logitech',
      },
      {
        'name': 'Sennheiser HD 650',
        'price': '499',
        'color': Colors.indigo,
        'icon': Icons.headphones,
        'brand': 'Sennheiser',
      },
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
      ),
      itemCount: headphones.length,
      itemBuilder: (context, index) {
        return ProductTile(
          productName: headphones[index]['name'],
          productPrice: headphones[index]['price'],
          productColor: headphones[index]['color'],
          productIcon: headphones[index]['icon'],
          productBrand: headphones[index]['brand'],
        );
      },
    );
  }
}
