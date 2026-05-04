import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WishlistModel extends ChangeNotifier {
  final List<String> _wishlistItems = [];

  List<String> get items => List.unmodifiable(_wishlistItems);

  void add(String item) {
    if (!_wishlistItems.contains(item)) {
      _wishlistItems.add(item);
      notifyListeners();
    }
  }

  void remove(String item) {
    _wishlistItems.remove(item);
    notifyListeners();
  }

  bool isWishListed(String item) => _wishlistItems.contains(item);

  int get count => _wishlistItems.length;
}

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistCount = context.watch<WishlistModel>().count;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, top: 8),
            child: Badge(
              label: Text('$wishlistCount'),
              isLabelVisible: wishlistCount > 0,
              child: const Icon(Icons.favorite),
            ),
          ),
        ],
      ),
      body: ListView(
        children: const [
          ProductTile(productName: 'Angkor Wat Tour'),
          ProductTile(productName: 'Bayon Temple Guide'),
          ProductTile(productName: 'Mekong River Cruise'),
          ProductTile(productName: 'Phnom Penh City Map'),
        ],
      ),
    );
  }
}

class ProductTile extends StatelessWidget {
  final String productName;

  const ProductTile({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistModel>();
    final isFav = wishlist.isWishListed(productName);

    return ListTile(
      title: Text(productName),
      trailing: IconButton(
        icon: Icon(
          isFav ? Icons.favorite : Icons.favorite_border,
          color: isFav ? Colors.red : null,
        ),
        onPressed: () {
          if (isFav) {
            wishlist.remove(productName);
          } else {
            wishlist.add(productName);
          }
        },
      ),
    );
  }
}
