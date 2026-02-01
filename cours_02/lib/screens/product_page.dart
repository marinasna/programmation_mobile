import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:formation_flutter/model/product.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductInh(
      product: generateProduct(),
      child: Builder(
        builder: (context) => Scaffold(
          body: Stack(
            children: [
              // image du produit
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 300,
                child: ProductInh.of(context).picture != null
                    ? Image.network(
                        ProductInh.of(context).picture!,
                        fit: BoxFit.cover,
                      )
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
                          ProductInh.of(context).name ?? 'Nom inconnu',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          ProductInh.of(context).brands?.join(", ") ??
                              'Marque inconnue',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        InfoProduit(
                          label: 'Quantité',
                          value: ProductInh.of(context).quantity ?? '',
                        ),
                        InfoProduit(
                          label: 'Vendu',
                          value:
                              ProductInh.of(
                                context,
                              ).manufacturingCountries?.join(", ") ??
                              '',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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

class ProductInh extends InheritedWidget {
  const ProductInh({super.key, required super.child, required this.product});

  final Product product;

  static Product of(BuildContext context) {
    final ProductInh? result = context
        .dependOnInheritedWidgetOfExactType<ProductInh>();
    assert(result != null, 'No ProductInh found in context');
    return result!.product;
  }

  @override
  bool updateShouldNotify(ProductInh oldWidget) {
    return product != oldWidget.product;
  }
}
