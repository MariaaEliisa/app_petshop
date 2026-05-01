import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config.dart';
import '../models/product.dart';

class ProductsApi {
  final http.Client _client;

  ProductsApi({http.Client? client}) : _client = client ?? http.Client();

  Uri _uri(String path) {
    final base = apiBaseUrl.endsWith('/')
        ? apiBaseUrl.substring(0, apiBaseUrl.length - 1)
        : apiBaseUrl;
    final cleanPath = path.startsWith('/') ? path : '/$path';
    return Uri.parse('$base$cleanPath');
  }

  Future<List<Product>> listProducts() async {
    final res = await _client.get(_uri('/products'));
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('Falha ao listar produtos (${res.statusCode}).');
    }
    final data = jsonDecode(res.body);
    if (data is! List) return [];
    return data
        .map((e) => Product.fromJson((e as Map).cast<String, dynamic>()))
        .toList();
  }

  Future<Product> createProduct(Product product) async {
    final res = await _client.post(
      _uri('/products'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()..remove('id')),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('Falha ao criar produto (${res.statusCode}).');
    }
    final data = jsonDecode(res.body);
    if (data is! Map) {
      throw Exception('Resposta inválida ao criar produto.');
    }
    return Product.fromJson(data.cast<String, dynamic>());
  }
}

