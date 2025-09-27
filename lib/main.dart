// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';
import 'home_screen.dart';
import 'products_screen.dart';
import 'cart_screen.dart';
import 'product_model.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const FastFoodXApp(),
    ),
  );
}

class FastFoodXApp extends StatelessWidget {
  const FastFoodXApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FastFoodX',
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Mock data for products
  final List<Product> drinks = [
    Product(
        name: 'Refrigerante Lata',
        price: 5.00,
        imageUrl: 'assets/images/refrigerante.png'),
    Product(
        name: 'Suco Natural', price: 8.00, imageUrl: 'assets/images/suco.png'),
    Product(
        name: 'Água Mineral', price: 3.00, imageUrl: 'assets/images/agua.png'),
  ];
  final List<Product> pizzas = [
    Product(
        name: 'Mussarela',
        price: 25.00,
        imageUrl: 'assets/images/mussarela.png'),
    Product(
        name: 'Calabresa',
        price: 28.00,
        imageUrl: 'assets/images/calabresa.png'),
    Product(
        name: 'Frango c/ Catupiry',
        price: 30.00,
        imageUrl: 'assets/images/frango_catupiry.png'),
  ];
  final List<Product> sandwiches = [
    Product(
        name: 'Cheeseburger',
        price: 12.00,
        imageUrl: 'assets/images/cheeseburger.png'),
    Product(
        name: 'X-Bacon',
        price: 15.00,
        imageUrl: 'assets/images/cheesebacon.png'),
    Product(
        name: 'Veggie Burger',
        price: 14.00,
        imageUrl: 'assets/images/veggie.png'),
  ];

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(drinks: drinks, pizzas: pizzas, sandwiches: sandwiches),
      ProductsScreen(title: 'Bebidas', products: drinks),
      ProductsScreen(title: 'Pizzas', products: pizzas),
      ProductsScreen(title: 'Sanduíches', products: sandwiches),
      const CartScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FastFoodX',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(
              icon: Icon(Icons.local_drink), label: 'Bebidas'),
          BottomNavigationBarItem(
              icon: Icon(Icons.local_pizza), label: 'Pizzas'),
          BottomNavigationBarItem(
              icon: Icon(Icons.fastfood), label: 'Sanduíches'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Carrinho'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
      ),
    );
  }
}
