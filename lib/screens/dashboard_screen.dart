import 'dart:async';
import 'package:flutter/material.dart';
import '../models/product.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import '../widgets/product_card.dart';
import 'detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String username;

  DashboardScreen({required this.username});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  final List<Product> coffeeProducts = [
    Product(
      name: "Cappuccino",
      description: "With Oat Milk",
      price: 4.29,
      image: "assets/images/cappuccino.png",
    ),
    Product(
      name: "Americano",
      description: "With Cinnamon Powder",
      price: 3.21,
      image: "assets/images/americano.jpeg",
    ),
    Product(
      name: "Caramel Macchiato",
      description: "Hot, Caramel Sauce, Espresso",
      price: 4.79,
      image: "assets/images/Caramel Macchiato.jpeg",
    ),
    Product(
      name: "Espresso",
      description: "Strong and bold",
      price: 2.50,
      image: "assets/images/espresso.jpeg",
    ),
    Product(
      name: "Latte",
      description: "Delicious creamy coffee",
      price: 3.50,
      image: "assets/images/latte.jpeg",
    ),
  ];

  final List<Product> foodProducts = [
    Product(
      name: "Croissant",
      description: "Buttery and flaky",
      price: 2.99,
      image: "assets/images/crossain.jpeg",
    ),
    Product(
      name: "Bagel",
      description: "With Cream Cheese",
      price: 3.49,
      image: "assets/images/bagel.jpeg",
    ),
    Product(
      name: "Muffin",
      description: "Blueberry",
      price: 2.75,
      image: "assets/images/muffin.jpeg",
    ),
    Product(
      name: "Sandwich",
      description: "Chicken and Lettuce",
      price: 5.99,
      image: "assets/images/sandwich.jpeg",
    ),
    Product(
      name: "Toast",
      description: "With Avocado and Eggs",
      price: 4.29,
      image: "assets/images/toast.jpeg",
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  List<Product> _searchResults = [];
  late TabController _tabController;
  late PageController _pageController;
  int _selectedIndex = 0;
  final List<Product> cartItems = [];
  bool _isSearching = false;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _pageController = PageController(initialPage: 0);

    // Automatically switch banners every 3 seconds
    Timer.periodic(Duration(seconds: 3), (Timer timer) {
      if (_pageController.hasClients) {
        setState(() {
          _currentPage = (_currentPage + 1) % 3;
        });
        _pageController.animateToPage(
          _currentPage,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _performSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _isSearching = false;
        _searchResults.clear();
      } else {
        _isSearching = true;
        _searchResults = [
          ...coffeeProducts,
          ...foodProducts
        ].where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase())).toList();
      }
    });
  }

  Widget _buildProductGrid(List<Product> products) {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(
          product: products[index],
          onAddToCart: () {
            setState(() {
              cartItems.add(products[index]);
            });
          },
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(product: products[index]),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildContent() {
    if (_isSearching) {
      return _buildProductGrid(_searchResults);
    }
    switch (_selectedIndex) {
      case 0:
        return Column(
          children: [
            TabBar(
              controller: _tabController,
              indicatorColor: Colors.orange,
              labelColor: Colors.orange,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: "Coffee"),
                Tab(text: "Food"),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildProductGrid(coffeeProducts),
                  _buildProductGrid(foodProducts),
                ],
              ),
            ),
          ],
        );
      case 1:
        return CartScreen(cartItems: cartItems);
      case 2:
        return ProfileScreen(username: widget.username);
      default:
        return SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: _performSearch,
            style: TextStyle(color: Colors.white),
            cursorColor: Colors.orange,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              hintText: "Search for coffee or food...",
              hintStyle: TextStyle(color: Colors.grey[500]),
              prefixIcon: Icon(Icons.search, color: Colors.orange),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30.0),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              height: 120, // Adjust banner height
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black54,
                    blurRadius: 8.0,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: PageView(
                controller: _pageController,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: Image.asset(
                      "assets/images/banner.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: Image.asset(
                      "assets/images/banner2.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: Image.asset(
                      "assets/images/banner3.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: _buildContent()),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
