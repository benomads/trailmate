import 'package:flutter/material.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';

import '../services/api_service.dart';
import '../theme/app_theme.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();
  final _priceController = TextEditingController();
  final _originalPriceController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _featuresController = TextEditingController();
  final _sellerNameController = TextEditingController();
  final _sellerLocationController = TextEditingController();

  String _selectedCategory = 'Backpacks';
  String _selectedCondition = 'New';
  String _selectedSellerType = 'Individual';
  bool _isLoading = false;

  final List<String> _categories = [
    'Backpacks',
    'Footwear',
    'Clothing',
    'Camping',
    'Accessories',
  ];
  final List<String> _conditions = ['New', 'Like New', 'Used'];
  final List<String> _sellerTypes = ['Individual', 'Shop'];

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _priceController.dispose();
    _originalPriceController.dispose();
    _imageUrlController.dispose();
    _featuresController.dispose();
    _sellerNameController.dispose();
    _sellerLocationController.dispose();
    super.dispose();
  }

  Future<void> _submitProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final features = _featuresController.text
          .split(',')
          .map((f) => f.trim())
          .where((f) => f.isNotEmpty)
          .toList();

      await ApiService().createProduct(
        name: _nameController.text,
        brand: _brandController.text,
        price: double.parse(_priceController.text),
        originalPrice: _originalPriceController.text.isNotEmpty
            ? double.parse(_originalPriceController.text)
            : null,
        category: _selectedCategory,
        condition: _selectedCondition,
        features: features,
        imageUrl: _imageUrlController.text.isNotEmpty
            ? _imageUrlController.text
            : null,
        sellerName: _sellerNameController.text,
        sellerType: _selectedSellerType,
        sellerLocation: _sellerLocationController.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.addProductSuccess),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppLocalizations.of(context)!.errorPrefix}$e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addProductTitle),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.addProductInfo,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: l10n.addProductName,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) =>
                    value?.isEmpty ?? true ? l10n.addProductNameRequired : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _brandController,
                decoration: InputDecoration(
                  labelText: l10n.addProductBrand,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => value?.isEmpty ?? true
                    ? l10n.addProductBrandRequired
                    : null,
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _priceController,
                      decoration: InputDecoration(
                        labelText: l10n.addProductPrice,
                        border: const OutlineInputBorder(),
                        prefixText: '\$ ',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value?.isEmpty ?? true)
                          return l10n.addProductPriceRequired;
                        if (double.tryParse(value!) == null) {
                          return l10n.addProductPriceInvalid;
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _originalPriceController,
                      decoration: InputDecoration(
                        labelText: l10n.addProductOriginalPrice,
                        border: const OutlineInputBorder(),
                        prefixText: '\$ ',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: InputDecoration(
                        labelText: l10n.addProductCategory,
                        border: const OutlineInputBorder(),
                      ),
                      items: _categories
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() => _selectedCategory = value!);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCondition,
                      decoration: InputDecoration(
                        labelText: l10n.addProductCondition,
                        border: const OutlineInputBorder(),
                      ),
                      items: _conditions
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() => _selectedCondition = value!);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _featuresController,
                decoration: InputDecoration(
                  labelText: l10n.addProductFeatures,
                  border: const OutlineInputBorder(),
                  hintText: l10n.addProductFeaturesHint,
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _imageUrlController,
                decoration: InputDecoration(
                  labelText: l10n.addProductImageUrl,
                  border: const OutlineInputBorder(),
                  hintText: 'https://...',
                ),
              ),
              const SizedBox(height: 24),

              Text(
                l10n.addProductSellerInfo,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _sellerNameController,
                decoration: InputDecoration(
                  labelText: l10n.addProductSellerName,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => value?.isEmpty ?? true
                    ? l10n.addProductSellerNameRequired
                    : null,
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedSellerType,
                      decoration: InputDecoration(
                        labelText: l10n.addProductSellerType,
                        border: const OutlineInputBorder(),
                      ),
                      items: _sellerTypes
                          .map(
                            (t) => DropdownMenuItem(value: t, child: Text(t)),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() => _selectedSellerType = value!);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _sellerLocationController,
                      decoration: InputDecoration(
                        labelText: l10n.addProductSellerLocation,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) => value?.isEmpty ?? true
                          ? l10n.addProductLocationRequired
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitProduct,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(l10n.addProductSubmit),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
