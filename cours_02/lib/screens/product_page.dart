import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:provider/provider.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductNotifier(),
      child: Scaffold(
        body: Consumer<ProductNotifier>(
          builder: (context, notifier, child) {
            final product = notifier.product;
            if (product == null) {
              return const LoadingPage();
            }
            return Stack(
              children: [
                // image du produit
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 300,
                  child: product.picture != null
                      ? Image.network(product.picture!, fit: BoxFit.cover)
                      : Container(color: Colors.grey),
                ),
                // info produit
                Positioned.fill(
                  top: 280,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16.0),
                        topRight: Radius.circular(16.0),
                      ),
                    ),
                    padding: const EdgeInsets.only(
                      top: 30.0,
                      left: 20.0,
                      right: 20.0,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name ?? 'Nom inconnu',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            product.brands?.join(", ") ?? 'Marque inconnue',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          InfoProduit(
                            label: 'Quantité',
                            value: product.quantity ?? '',
                          ),
                          InfoProduit(
                            label: 'Vendu',
                            value:
                                product.manufacturingCountries?.join(", ") ??
                                '',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ProductNotifier extends ChangeNotifier {
  Product? _product;

  Product? get product => _product;

  ProductNotifier() {
    loadProduct();
  }

  void loadProduct() {
    _product = generateProduct();
    notifyListeners();
  }
}

class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class InfoProduit extends StatelessWidget {
  final String label;
  final String value;

  const InfoProduit({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white, width: 1.0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Text(value, style: const TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }
}
