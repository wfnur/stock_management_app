import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/stock.dart';
import '../database/database_helper.dart';

class StockProvider with ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  List<Product> _products = [];
  List<Stock> _stocks = [];

  List<Product> get products => _products;
  List<Stock> get stocks => _stocks;

  Future<void> loadProducts() async {
    _products = await _databaseHelper.getProducts();
    _calculateStocks();
    notifyListeners();
  }

  Future<void> addProduct(Product product) async {
    await _databaseHelper.insertProduct(product);
    await loadProducts();
  }

  Future<void> deleteProduct(int id) async {
    await _databaseHelper.deleteProduct(id);
    await loadProducts();
  }

  void _calculateStocks() {
    Map<String, Stock> stockMap = {};

    for (var product in _products) {
      if (!stockMap.containsKey(product.name)) {
        stockMap[product.name] = Stock(
          name: product.name,
          totalPurchase: 0,
          totalSale: 0,
          currentStock: 0,
          totalPurchaseValue: 0,
          totalSaleValue: 0,
        );
      }

      var stock = stockMap[product.name]!;
      if (product.type == 'purchase') {
        stock = Stock(
          name: stock.name,
          totalPurchase: stock.totalPurchase + product.quantity,
          totalSale: stock.totalSale,
          currentStock: stock.currentStock + product.quantity,
          totalPurchaseValue: stock.totalPurchaseValue + (product.quantity * product.price),
          totalSaleValue: stock.totalSaleValue,
        );
      } else if (product.type == 'sale') {
        stock = Stock(
          name: stock.name,
          totalPurchase: stock.totalPurchase,
          totalSale: stock.totalSale + product.quantity,
          currentStock: stock.currentStock - product.quantity,
          totalPurchaseValue: stock.totalPurchaseValue,
          totalSaleValue: stock.totalSaleValue + (product.quantity * product.price),
        );
      }
      stockMap[product.name] = stock;
    }

    _stocks = stockMap.values.toList();
  }

  int getTotalItemsSold() {
    return _products
        .where((product) => product.type == 'sale')
        .fold(0, (sum, product) => sum + product.quantity);
  }

  double getTotalSalesValue() {
    return _products
        .where((product) => product.type == 'sale')
        .fold(0.0, (sum, product) => sum + (product.quantity * product.price));
  }

  int getTotalItemsPurchased() {
    return _products
        .where((product) => product.type == 'purchase')
        .fold(0, (sum, product) => sum + product.quantity);
  }

  double getTotalPurchaseValue() {
    return _products
        .where((product) => product.type == 'purchase')
        .fold(0.0, (sum, product) => sum + (product.quantity * product.price));
  }
} 