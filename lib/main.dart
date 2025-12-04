import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/cart_page.dart';
import 'pages/profile_page.dart';
import 'models/product.dart';
import 'models/cart_item.dart';

void main() {
  runApp(const MainScreen());
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce Simple',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  final List<CartItem> _cartItems = [];

  void _onAddToCart(Product product) {
    setState(() {
      final existingItemIndex = _cartItems.indexWhere(
        (item) => item.product.id == product.id,
      );
      if (existingItemIndex >= 0) {
        _cartItems[existingItemIndex].quantity++;
      } else {
        _cartItems.add(CartItem(product: product));
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} added to cart'),
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }

  void _onCheckout() {
    setState(() {
      _cartItems.clear();
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Checkout successful!')));
  }

  void _onRemoveFromCart(CartItem cartItem) {
    setState(() {
      _cartItems.remove(cartItem);
    });
  }

  void _onUpdateQuantity(CartItem cartItem) {
    setState(() {
      final index = _cartItems.indexWhere(
        (item) => item.product.id == cartItem.product.id,
      );
      if (index >= 0) {
        if (cartItem.quantity <= 0) {
          _cartItems.removeAt(index);
        } else {
          _cartItems[index] = cartItem.copyWith(quantity: cartItem.quantity);
        }
      }
    });
  }

  final List<Widget> _pages = [];

  @override
  Widget build(BuildContext context) {
    _pages.clear();
    _pages.addAll([
      HomePage(onAddToCart: _onAddToCart),
      CartPage(
        cartItems: _cartItems,
        onRemoveFromCart: _onRemoveFromCart,
        onUpdateQuantity: _onUpdateQuantity,
        onCheckout: _onCheckout,
        onRemoveItem: (CartItem p1) {},
      ),
      const ProfilePage(),
    ]);

    final pages = [
      HomePage(onAddToCart: _onAddToCart),
      CartPage(
        cartItems: _cartItems,
        onCheckout: _onCheckout,
        onRemoveFromCart: (CartItem p1) {},
        onUpdateQuantity: (CartItem p1) {},
        onRemoveItem: (CartItem p1) {},
      ),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
