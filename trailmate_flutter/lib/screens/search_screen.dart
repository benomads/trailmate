import 'package:flutter/material.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';

import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../models/trail.dart';
import '../models/partner.dart';
import '../models/product.dart';
import 'trail_details_screen.dart';
import 'chat_screen.dart';

class TrailMateSearchDelegate extends SearchDelegate<String> {
  final String fieldLabel;
  TrailMateSearchDelegate(this.fieldLabel);

  @override
  String get searchFieldLabel => fieldLabel;

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.trim().isEmpty) {
      return Center(child: Text(AppLocalizations.of(context)!.searchEnterTerm));
    }
    return _SearchResults(query: query);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.trim().isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.searchSuggestFor,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            _SuggestionChip(
              icon: Icons.terrain,
              label: AppLocalizations.of(context)!.searchTrails,
              onTap: () {
                query = '';
                showResults(context);
              },
            ),
            _SuggestionChip(
              icon: Icons.people,
              label: AppLocalizations.of(context)!.searchPartners,
              onTap: () {
                query = '';
                showResults(context);
              },
            ),
            _SuggestionChip(
              icon: Icons.shopping_bag,
              label: AppLocalizations.of(context)!.searchProducts,
              onTap: () {
                query = '';
                showResults(context);
              },
            ),
          ],
        ),
      );
    }
    return _SearchResults(query: query);
  }
}

class _SuggestionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SuggestionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.gray600),
      title: Text(label),
      onTap: onTap,
    );
  }
}

class _SearchResults extends StatefulWidget {
  final String query;

  const _SearchResults({required this.query});

  @override
  State<_SearchResults> createState() => _SearchResultsState();
}

class _SearchResultsState extends State<_SearchResults> {
  List<Trail> _trails = [];
  List<Partner> _partners = [];
  List<Product> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _search();
  }

  @override
  void didUpdateWidget(_SearchResults oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.query != widget.query) {
      _search();
    }
  }

  Future<void> _search() async {
    setState(() => _isLoading = true);
    final q = widget.query.toLowerCase();

    try {
      final results = await Future.wait([
        ApiService().getTrails(),
        ApiService().getPartners(),
        ApiService().getProducts(),
      ]);

      final allTrails = results[0] as List<Trail>;
      final allPartners = results[1] as List<Partner>;
      final allProducts = results[2] as List<Product>;

      setState(() {
        _trails = allTrails
            .where(
              (t) =>
                  t.name.toLowerCase().contains(q) ||
                  t.location.toLowerCase().contains(q) ||
                  t.difficulty.toLowerCase().contains(q),
            )
            .toList();
        _partners = allPartners
            .where(
              (p) =>
                  p.name.toLowerCase().contains(q) ||
                  p.location.toLowerCase().contains(q),
            )
            .toList();
        _products = allProducts
            .where(
              (p) =>
                  p.name.toLowerCase().contains(q) ||
                  p.brand.toLowerCase().contains(q) ||
                  p.category.toLowerCase().contains(q),
            )
            .toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final totalResults = _trails.length + _partners.length + _products.length;
    if (totalResults == 0) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: AppTheme.gray400),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(
                context,
              )!.searchNoResults(widget.query),
              style: TextStyle(fontSize: 16, color: AppTheme.gray500),
            ),
          ],
        ),
      );
    }

    return ListView(
      children: [
        if (_trails.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              AppLocalizations.of(
                context,
              )!.searchTrailsCount(_trails.length),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),
          ),
          ..._trails.map(
            (trail) => ListTile(
              leading: Icon(Icons.terrain, color: AppTheme.green600),
              title: Text(trail.name),
              subtitle: Text('${trail.location} - ${trail.difficulty}'),
              trailing: Text(trail.distance),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TrailDetailsScreen(trailId: trail.id),
                  ),
                );
              },
            ),
          ),
        ],
        if (_partners.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              AppLocalizations.of(
                context,
              )!.searchPartnersCount(_partners.length),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),
          ),
          ..._partners.map(
            (partner) => ListTile(
              leading: CircleAvatar(
                backgroundColor: AppTheme.primary,
                child: Text(
                  partner.avatar,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(partner.name),
              subtitle: Text('${partner.location} - ${partner.experience}'),
            ),
          ),
        ],
        if (_products.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              AppLocalizations.of(
                context,
              )!.searchProductsCount(_products.length),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),
          ),
          ..._products.map(
            (product) => ListTile(
              leading: Icon(Icons.shopping_bag, color: AppTheme.blue600),
              title: Text(product.name),
              subtitle: Text('${product.brand} - ${product.category}'),
              trailing: Text('\$${product.price.toStringAsFixed(2)}'),
            ),
          ),
        ],
      ],
    );
  }
}
