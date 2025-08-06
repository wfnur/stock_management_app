class Stock {
  final String name;
  final int totalPurchase;
  final int totalSale;
  final int currentStock;
  final double totalPurchaseValue;
  final double totalSaleValue;

  Stock({
    required this.name,
    required this.totalPurchase,
    required this.totalSale,
    required this.currentStock,
    required this.totalPurchaseValue,
    required this.totalSaleValue,
  });

  double get profit => totalSaleValue - (totalSale * (totalPurchaseValue / totalPurchase));
} 