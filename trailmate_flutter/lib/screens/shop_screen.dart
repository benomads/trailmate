import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';

import '../models/product.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_badge.dart';
import '../widgets/rating_stars.dart';
import 'package:badges/badges.dart' as badges;
import 'add_product_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  late Future<List<Product>> _productsFuture;
  String? _selectedCategory;
  Set<int> _favoriteProductIds = {};

  // Cart: productId -> quantity
  final Map<int, int> _cart = {};
  // Keep products in cart for display
  final Map<int, Product> _cartProducts = {};

  @override
  void initState() {
    super.initState();
    _productsFuture = ApiService().getProducts();
    _loadFavorites();
  }

  void _loadFavorites() async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser != null) {
      try {
        final favIds = await ApiService().getFavoriteProducts(
          currentUser['userId'],
        );
        setState(() {
          _favoriteProductIds = favIds.toSet();
        });
      } catch (_) {}
    }
  }

  void _refreshProducts() {
    setState(() {
      _selectedCategory = null;
      _productsFuture = ApiService().getProducts();
    });
  }

  void _filterByCategory(String category) {
    setState(() {
      if (_selectedCategory == category) {
        _selectedCategory = null;
        _productsFuture = ApiService().getProducts();
      } else {
        _selectedCategory = category;
        _productsFuture = ApiService().getProductsByCategory(category);
      }
    });
  }

  void _toggleFavorite(int productId) async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser == null) return;
    try {
      await ApiService().toggleFavorite(
        currentUser['userId'],
        productId,
        'product',
      );
      setState(() {
        if (_favoriteProductIds.contains(productId)) {
          _favoriteProductIds.remove(productId);
        } else {
          _favoriteProductIds.add(productId);
        }
      });
    } catch (_) {}
  }

  void _addToCart(Product product) {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _cart[product.id] = (_cart[product.id] ?? 0) + 1;
      _cartProducts[product.id] = product;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.shopAddedToCart(product.name)),
        backgroundColor: AppTheme.green600,
        duration: const Duration(seconds: 1),
        action: SnackBarAction(
          label: l10n.shopCart,
          textColor: Colors.white,
          onPressed: _showCart,
        ),
      ),
    );
  }

  void _removeFromCart(int productId) {
    setState(() {
      _cart.remove(productId);
      _cartProducts.remove(productId);
    });
  }

  void _updateCartQuantity(int productId, int quantity) {
    setState(() {
      if (quantity <= 0) {
        _cart.remove(productId);
        _cartProducts.remove(productId);
      } else {
        _cart[productId] = quantity;
      }
    });
  }

  int get _cartItemCount {
    int count = 0;
    for (final qty in _cart.values) {
      count += qty;
    }
    return count;
  }

  double get _cartTotal {
    double total = 0;
    for (final entry in _cart.entries) {
      final product = _cartProducts[entry.key];
      if (product != null) {
        total += product.price * entry.value;
      }
    }
    return total;
  }

  void _showCart() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return DraggableScrollableSheet(
              initialChildSize: 0.65,
              minChildSize: 0.3,
              maxChildSize: 0.9,
              expand: false,
              builder: (context, scrollController) {
                return Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppTheme.gray300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.shopping_cart),
                              const SizedBox(width: 8),
                              Text(
                                l10n.shopCart,
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                              if (_cartItemCount > 0) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primary,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '$_cartItemCount',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          if (_cart.isNotEmpty)
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _cart.clear();
                                  _cartProducts.clear();
                                });
                                setSheetState(() {});
                              },
                              child: Text(
                                l10n.shopCartClear,
                                style: TextStyle(color: AppTheme.red600),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _cart.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.shopping_cart_outlined,
                                    size: 64,
                                    color: AppTheme.gray400,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    l10n.shopCartEmpty,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: AppTheme.gray500,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    l10n.shopCartEmptyHint,
                                    style: TextStyle(color: AppTheme.gray400),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              controller: scrollController,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              itemCount: _cart.length,
                              itemBuilder: (context, index) {
                                final productId = _cart.keys.elementAt(index);
                                final product = _cartProducts[productId]!;
                                final quantity = _cart[productId]!;

                                return Card(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: CachedNetworkImage(
                                            imageUrl: product.imageUrl,
                                            width: 64,
                                            height: 64,
                                            fit: BoxFit.cover,
                                            errorWidget:
                                                (context, url, error) =>
                                                    Container(
                                                      width: 64,
                                                      height: 64,
                                                      color: AppTheme.gray100,
                                                      child: const Icon(
                                                        Icons.shopping_bag,
                                                        size: 24,
                                                      ),
                                                    ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                product.name,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                product.brand,
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.bodySmall,
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '\$${product.price.toStringAsFixed(2)}',
                                                style: TextStyle(
                                                  color: AppTheme.green600,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            _CartQuantityButton(
                                              icon: Icons.remove,
                                              onTap: () {
                                                setState(
                                                  () => _updateCartQuantity(
                                                    productId,
                                                    quantity - 1,
                                                  ),
                                                );
                                                setSheetState(() {});
                                              },
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                  ),
                                              child: Text(
                                                '$quantity',
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            _CartQuantityButton(
                                              icon: Icons.add,
                                              onTap: () {
                                                setState(
                                                  () => _updateCartQuantity(
                                                    productId,
                                                    quantity + 1,
                                                  ),
                                                );
                                                setSheetState(() {});
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    if (_cart.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide(color: AppTheme.gray200),
                          ),
                        ),
                        child: SafeArea(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    l10n.shopTotal,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineSmall,
                                  ),
                                  Text(
                                    '\$${_cartTotal.toStringAsFixed(2)}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(color: AppTheme.green600),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    _showCheckoutDialog();
                                  },
                                  icon: const Icon(Icons.payment),
                                  label: Text(
                                    l10n.shopCheckout,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  void _showCheckoutDialog() {
    final l10n = AppLocalizations.of(context)!;
    final items = _cart.entries.map((entry) {
      final product = _cartProducts[entry.key]!;
      return '${product.name} x${entry.value} — \$${(product.price * entry.value).toStringAsFixed(2)}';
    }).toList();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shopCheckoutTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(item),
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.shopTotal,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${_cartTotal.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.green600,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              setState(() {
                _cart.clear();
                _cartProducts.clear();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.shopOrderPlaced),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
  }

  Future<void> _navigateToAddProduct() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddProductScreen()),
    );
    if (result == true) {
      _refreshProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Categories
              Text(
                l10n.shopCategories,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _CategoryCard(
                      icon: Icons.backpack,
                      label: l10n.shopBackpacks,
                      color: AppTheme.blue600,
                      isSelected: _selectedCategory == 'Backpacks',
                      onTap: () => _filterByCategory('Backpacks'),
                    ),
                    _CategoryCard(
                      icon: Icons.hiking,
                      label: l10n.shopFootwear,
                      color: AppTheme.primary,
                      isSelected: _selectedCategory == 'Footwear',
                      onTap: () => _filterByCategory('Footwear'),
                    ),
                    _CategoryCard(
                      icon: Icons.checkroom,
                      label: l10n.shopClothing,
                      color: AppTheme.purple600,
                      isSelected: _selectedCategory == 'Clothing',
                      onTap: () => _filterByCategory('Clothing'),
                    ),
                    _CategoryCard(
                      icon: Icons.outdoor_grill,
                      label: l10n.shopCamping,
                      color: AppTheme.orange600,
                      isSelected: _selectedCategory == 'Camping',
                      onTap: () => _filterByCategory('Camping'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Featured Products
              Text(
                l10n.shopFeatured,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              FutureBuilder<List<Product>>(
                future: _productsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 48,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 8),
                          Text('${l10n.errorPrefix}${snapshot.error}'),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _productsFuture = ApiService().getProducts();
                              });
                            },
                            child: Text(l10n.retry),
                          ),
                        ],
                      ),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(child: Text(l10n.shopNoProducts));
                  }

                  return Column(
                    children: snapshot.data!
                        .map(
                          (product) => _ProductCard(
                            product: product,
                            isFavorite: _favoriteProductIds.contains(
                              product.id,
                            ),
                            onToggleFavorite: () => _toggleFavorite(product.id),
                            cartQuantity: _cart[product.id] ?? 0,
                            onAddToCart: () => _addToCart(product),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
        // FABs at bottom
        Positioned(
          bottom: 16,
          right: 16,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(
                heroTag: 'cart',
                onPressed: _showCart,
                backgroundColor: AppTheme.green600,
                child: badges.Badge(
                  showBadge: _cartItemCount > 0,
                  badgeContent: Text(
                    '$_cartItemCount',
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  badgeStyle: const badges.BadgeStyle(
                    badgeColor: Colors.red,
                    padding: EdgeInsets.all(4),
                  ),
                  child: const Icon(Icons.shopping_cart, color: Colors.white),
                ),
              ),
              const SizedBox(height: 12),
              FloatingActionButton.extended(
                heroTag: 'sell',
                onPressed: _navigateToAddProduct,
                backgroundColor: AppTheme.primary,
                icon: const Icon(Icons.add, color: Colors.white),
                label: Text(
                  AppLocalizations.of(context)!.shopSellItem,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CartQuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CartQuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppTheme.gray100,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppTheme.gray300),
        ),
        child: Icon(icon, size: 16, color: AppTheme.gray700),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withOpacity(0.3)
                    : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: isSelected ? Border.all(color: color, width: 2) : null,
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final int cartQuantity;
  final VoidCallback onAddToCart;

  const _ProductCard({
    required this.product,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.cartQuantity,
    required this.onAddToCart,
  });

  void _showContactSellerDialog(BuildContext context, Product product) {
    final l10n = AppLocalizations.of(context)!;
    final messageController = TextEditingController(
      text:
          'Hi! I\'m interested in your "${product.name}" listed for \$${product.price.toStringAsFixed(2)}. Is it still available?',
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shopContactTitle(product.seller.name)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  product.seller.type == 'Shop'
                      ? Icons.storefront
                      : Icons.person,
                  size: 16,
                  color: AppTheme.gray600,
                ),
                const SizedBox(width: 8),
                Text(product.seller.name),
              ],
            ),
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: AppTheme.gray600),
                const SizedBox(width: 8),
                Text(product.seller.location),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: messageController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.shopMsgYour,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              final currentUser = ApiService().getCurrentUser();
              if (currentUser == null) {
                Navigator.pop(dialogContext);
                return;
              }
              try {
                await ApiService().sendMessage(
                  currentUser['userId'],
                  product.id,
                  messageController.text,
                );
              } catch (_) {}
              if (dialogContext.mounted) Navigator.pop(dialogContext);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.shopMsgSent(product.seller.name)),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: Text(l10n.send),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasDiscount = product.originalPrice != null;
    final discountPercent = hasDiscount
        ? (((product.originalPrice! - product.price) / product.originalPrice!) *
                  100)
              .toInt()
        : 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: CachedNetworkImage(
                  imageUrl: product.imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 180,
                    color: AppTheme.gray100,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    height: 180,
                    color: AppTheme.gray100,
                    child: const Center(
                      child: Icon(Icons.shopping_bag, size: 48),
                    ),
                  ),
                ),
              ),
              if (hasDiscount)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.red600,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '-$discountPercent%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: onToggleFavorite,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: isFavorite ? Colors.red : AppTheme.gray600,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                right: 8,
                child: CustomBadge.condition(product.condition),
              ),
            ],
          ),

          // Product Info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.brand,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.gray500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: AppTheme.green600),
                    ),
                    if (hasDiscount) ...[
                      const SizedBox(width: 8),
                      Text(
                        '\$${product.originalPrice!.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          decoration: TextDecoration.lineThrough,
                          color: AppTheme.gray500,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    RatingStars(rating: product.rating, size: 14),
                    const SizedBox(width: 8),
                    Text(
                      '(${product.reviews} reviews)',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: product.features
                      .map((feature) => CustomBadge.secondary(feature))
                      .toList(),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.gray50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        product.seller.type == 'Shop'
                            ? Icons.storefront
                            : Icons.person,
                        size: 16,
                        color: AppTheme.gray600,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.seller.name,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 12,
                                  color: AppTheme.gray500,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  product.seller.location,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(width: 8),
                                RatingStars(
                                  rating: product.seller.rating,
                                  size: 12,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.purple50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 16,
                        color: AppTheme.purple600,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          product.aiRecommendation,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppTheme.purple800),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: onAddToCart,
                        icon: const Icon(
                          Icons.shopping_cart_outlined,
                          size: 18,
                        ),
                        label: Text(
                          cartQuantity > 0
                              ? l10n.shopInCart(cartQuantity)
                              : l10n.shopAddToCart,
                        ),
                        style: cartQuantity > 0
                            ? ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.green600,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () =>
                            _showContactSellerDialog(context, product),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black,
                          side: BorderSide(color: AppTheme.gray300),
                        ),
                        child: Text(l10n.shopContact),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              l10n.shopSharePrefix(
                                product.name,
                                product.price.toStringAsFixed(2),
                              ),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.share),
                      style: IconButton.styleFrom(
                        side: BorderSide(color: AppTheme.gray300),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
