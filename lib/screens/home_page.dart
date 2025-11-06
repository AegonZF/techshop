import 'package:donut_app_8sc/tab/laptop_tab.dart';
import 'package:donut_app_8sc/tab/keyboard_tab.dart';
import 'package:donut_app_8sc/tab/monitor_tab.dart';
import 'package:donut_app_8sc/tab/mouse_tab.dart';
import 'package:donut_app_8sc/tab/headphones_tab.dart';
import 'package:donut_app_8sc/screens/cart_page.dart';
import 'package:donut_app_8sc/screens/login_page.dart';
import 'package:donut_app_8sc/utils/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:donut_app_8sc/utils/cart_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Tab> myTabs = [
    const Tab(icon: Icon(Icons.laptop_mac), text: 'Laptops'),
    const Tab(icon: Icon(Icons.keyboard), text: 'Teclados'),
    const Tab(icon: Icon(Icons.monitor), text: 'Monitores'),
    const Tab(icon: Icon(Icons.mouse), text: 'Mouse'),
    const Tab(icon: Icon(Icons.headphones), text: 'Audífonos'),
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myTabs.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          //Ícono de izquierda
          leading: Icon(
            Icons.menu,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          title: Text(
            'TechStore',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          //Ícono de la derecha
          actions: [
            // Botón de cambio de tema
            Consumer<ThemeModel>(
              builder: (context, themeModel, child) {
                return IconButton(
                  icon: Icon(
                    themeModel.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  tooltip: themeModel.isDarkMode ? 'Modo Claro' : 'Modo Oscuro',
                  onPressed: () {
                    themeModel.toggleTheme();
                  },
                );
              },
            ),
            // Botón de logout
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: IconButton(
                icon: Icon(
                  Icons.logout,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
                tooltip: 'Cerrar Sesión',
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Cerrar Sesión'),
                        content: const Text('¿Deseas cerrar sesión?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancelar'),
                          ),
                          TextButton(
                            onPressed: () {
                              // Limpiar el carrito al cerrar sesión
                              Provider.of<CartModel>(
                                context,
                                listen: false,
                              ).clearCart();
                              // Navegar al login y remover todas las rutas anteriores
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginPage(),
                                ),
                                (route) => false,
                              );
                            },
                            child: const Text(
                              'Cerrar Sesión',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            //1. Texto principal
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  const Text('Quiero ', style: TextStyle(fontSize: 24)),
                  Text(
                    'comprar',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            //2. Pestañas (TabBar)
            TabBar(
              tabs: myTabs,
              labelColor: Theme.of(context).colorScheme.primary,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Theme.of(context).colorScheme.primary,
            ),
            //3. Contenido de pestañas (TabBarView)
            const Expanded(
              child: TabBarView(
                children: [
                  LaptopTab(),
                  KeyboardTab(),
                  MonitorTab(),
                  MouseTab(),
                  HeadphonesTab(),
                ],
              ),
            ),
            //4. Carrito (Cart)
            Consumer<CartModel>(
              builder: (context, cart, child) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withAlpha((0.3 * 255).round()),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${cart.itemCount} Items | \$${cart.totalPrice}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Envío Gratis Incluido',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary,
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.onPrimary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CartPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Ver Carrito',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
