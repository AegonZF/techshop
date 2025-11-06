import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:donut_app_8sc/utils/cart_model.dart';

class ProductTile extends StatelessWidget {
  final String productName;
  final String productPrice;
  final dynamic productColor;
  final IconData productIcon;
  final String productBrand;

  const ProductTile({
    super.key,
    required this.productName,
    required this.productPrice,
    required this.productColor,
    required this.productIcon,
    required this.productBrand,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: productColor[50],
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: productColor[100],
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 18,
                  ),
                  child: Text(
                    '\$$productPrice',
                    style: TextStyle(
                      color: productColor[800],
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            // Icono del producto
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
              child: Icon(productIcon, size: 80, color: productColor[400]),
            ),
            // Nombre del producto
            Text(
              productName,
              style: TextStyle(
                color: productColor[800],
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            // Marca del producto
            Text(productBrand, style: TextStyle(color: Colors.grey[600])),
            // Botones
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Favorito
                  Icon(Icons.favorite, color: Colors.pink[400]),
                  // Agregar al carrito
                  TextButton(
                    onPressed: () {
                      Provider.of<CartModel>(
                        context,
                        listen: false,
                      ).addToCart(productName, productPrice);

                      // Mostrar mensaje de confirmación
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('$productName agregado al carrito'),
                          duration: const Duration(seconds: 1),
                          backgroundColor: Colors.green[700],
                        ),
                      );
                    },
                    child: const Text(
                      'Agregar',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
