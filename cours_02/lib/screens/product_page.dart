import 'package:flutter/material.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:provider/provider.dart';
import 'dart:convert';
import 'package:dio/dio.dart';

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
              if (notifier.isLoading) {
                return const LoadingPage();
              } else {
                return const Center(child: Text("Produit introuvable"));
              }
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

class Product_API {
  final String? name;
  final List<String>? brands;
  final String? quantity;
  final String? picture;
  final List<String>? manufacturingCountries;
  final String? barcode;

  Product_API({
    this.name,
    this.brands,
    this.quantity,
    this.picture,
    this.manufacturingCountries,
    this.barcode,
  });

  factory Product_API.fromJson(Map<String, dynamic> json) {
    return Product_API(
      name: json['name'],
      brands: json['brands'] is List
          ? (json['brands'] as List).cast<String>()
          : json['brands'] != null
          ? [json['brands']]
          : null,
      quantity: json['quantity'],
      picture: json['pictures']?['front'],
      manufacturingCountries: json['manufacturingCountries'] is List
          ? (json['manufacturingCountries'] as List).cast<String>()
          : json['manufacturingCountries'] != null
          ? [json['manufacturingCountries']]
          : null,
      barcode: json['barcode'],
    );
  }
}

class ProductResponse {
  final Product_API produit;

  ProductResponse({required this.produit});

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    final responseData = json['response'];
    if (responseData == null) {
      throw Exception("Produit introuvable");
    }
    return ProductResponse(produit: Product_API.fromJson(responseData));
  }
}

Product _convertToProduct(Product_API api) {
  return Product(
    name: api.name ?? "Nom inconnu",
    picture: api.picture,
    barcode: api.barcode ?? "",
    brands: api.brands,
    quantity: api.quantity,
    manufacturingCountries: api.manufacturingCountries,
  );
}

class ProductNotifier extends ChangeNotifier {
  Product? _product;
  bool _isLoading = false;

  ProductNotifier() {
    loadProduct("5000159484695");
  }

  Product? get product => _product;
  bool get isLoading => _isLoading;

  Future<void> loadProduct(String barcode) async {
    _isLoading = true;
    notifyListeners();

    try {
      final dio = Dio();

      final response = await dio.get(
        'https://api.formation-flutter.fr/v2/getProduct',
        queryParameters: {'barcode': barcode},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = (response.data is String)
            ? jsonDecode(response.data)
            : response.data;

        if (data['response'] != null) {
          final apiResponse = ProductResponse.fromJson(data);
          _product = _convertToProduct(apiResponse.produit);
        } else {
          debugPrint('Produit introuvable');
          _product = null;
        }
      }
    } catch (e) {
      debugPrint('Erreur réseau : $e');
      _product = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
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
