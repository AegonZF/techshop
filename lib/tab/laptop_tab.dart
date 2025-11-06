import 'package:donut_app_8sc/utils/product_tile.dart';
import 'package:flutter/material.dart';

class LaptopTab extends StatelessWidget {
  const LaptopTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de laptops disponibles
    final List<Map<String, dynamic>> laptops = [
      {
        'name': 'MacBook Pro 14"',
        'price': '1999',
        'color': Colors.grey,
        'icon': Icons.laptop_mac,
        'brand': 'Apple',
      },
      {
        'name': 'Dell XPS 15',
        'price': '1599',
        'color': Colors.blue,
        'icon': Icons.laptop,
        'brand': 'Dell',
      },
      {
        'name': 'HP Pavilion',
        'price': '899',
        'color': Colors.teal,
        'icon': Icons.laptop,
        'brand': 'HP',
      },
      {
        'name': 'Lenovo ThinkPad',
        'price': '1299',
        'color': Colors.red,
        'icon': Icons.laptop_chromebook,
        'brand': 'Lenovo',
      },
      {
        'name': 'ASUS ROG Strix',
        'price': '1799',
        'color': Colors.deepOrange,
        'icon': Icons.laptop,
        'brand': 'ASUS',
      },
      {
        'name': 'Acer Aspire 5',
        'price': '699',
        'color': Colors.green,
        'icon': Icons.laptop,
        'brand': 'Acer',
      },
      {
        'name': 'MSI Gaming',
        'price': '1499',
        'color': Colors.purple,
        'icon': Icons.laptop_windows,
        'brand': 'MSI',
      },
      {
        'name': 'Surface Laptop 5',
        'price': '1199',
        'color': Colors.indigo,
        'icon': Icons.laptop_mac,
        'brand': 'Microsoft',
      },
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
      ),
      itemCount: laptops.length,
      itemBuilder: (context, index) {
        return ProductTile(
          productName: laptops[index]['name'],
          productPrice: laptops[index]['price'],
          productColor: laptops[index]['color'],
          productIcon: laptops[index]['icon'],
          productBrand: laptops[index]['brand'],
        );
      },
    );
  }
}
