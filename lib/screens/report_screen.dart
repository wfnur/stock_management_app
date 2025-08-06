import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stock_provider.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StockProvider>().loadProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Penjualan'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<StockProvider>().loadProducts();
            },
          ),
        ],
      ),
      body: Consumer<StockProvider>(
        builder: (context, stockProvider, child) {
          final totalItemsSold = stockProvider.getTotalItemsSold();
          final totalSalesValue = stockProvider.getTotalSalesValue();
          final totalItemsPurchased = stockProvider.getTotalItemsPurchased();
          final totalPurchaseValue = stockProvider.getTotalPurchaseValue();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSummaryCard(
                  'Ringkasan Penjualan',
                  [
                    _buildSummaryRow('Total Barang Terjual', '$totalItemsSold unit'),
                    _buildSummaryRow('Total Nilai Penjualan', 'Rp ${totalSalesValue.toStringAsFixed(0)}'),
                  ],
                  Colors.green,
                ),
                const SizedBox(height: 16),
                _buildSummaryCard(
                  'Ringkasan Pembelian',
                  [
                    _buildSummaryRow('Total Barang Dibeli', '$totalItemsPurchased unit'),
                    _buildSummaryRow('Total Nilai Pembelian', 'Rp ${totalPurchaseValue.toStringAsFixed(0)}'),
                  ],
                  Colors.blue,
                ),
                const SizedBox(height: 16),
                _buildSummaryCard(
                  'Ringkasan Keuntungan',
                  [
                    _buildSummaryRow(
                      'Total Keuntungan',
                      'Rp ${(totalSalesValue - (totalItemsSold * (totalPurchaseValue / (totalItemsPurchased == 0 ? 1 : totalItemsPurchased)))).toStringAsFixed(0)}',
                      color: totalSalesValue > (totalItemsSold * (totalPurchaseValue / (totalItemsPurchased == 0 ? 1 : totalItemsPurchased))) ? Colors.green : Colors.red,
                    ),
                  ],
                  Colors.orange,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Riwayat Transaksi',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildTransactionHistory(stockProvider),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCard(String title, List<Widget> children, Color color) {
    return Card(
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 12),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionHistory(StockProvider stockProvider) {
    final transactions = stockProvider.products;
    
    if (transactions.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Center(
            child: Column(
              children: [
                Icon(
                  Icons.history,
                  size: 48,
                  color: Colors.grey,
                ),
                SizedBox(height: 16),
                Text(
                  'Belum ada transaksi',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: transaction.type == 'purchase' ? Colors.green : Colors.orange,
              child: Icon(
                transaction.type == 'purchase' ? Icons.shopping_cart : Icons.point_of_sale,
                color: Colors.white,
              ),
            ),
            title: Text(transaction.name),
            subtitle: Text(
              '${transaction.quantity} unit @ Rp ${transaction.price.toStringAsFixed(0)}',
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  transaction.type == 'purchase' ? 'Pembelian' : 'Penjualan',
                  style: TextStyle(
                    color: transaction.type == 'purchase' ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Rp ${(transaction.quantity * transaction.price).toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
} 