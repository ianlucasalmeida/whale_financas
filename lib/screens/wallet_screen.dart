import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/asset.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Escuta os dados do Provider (Carteira e Câmbio)
    final provider = context.watch<AppProvider>();
    final wallet = provider.wallet;

    // Cálculo do valor total da carteira
    double totalPortfolio = 0;
    for (var asset in wallet) {
      // Tenta pegar o preço atual da API, se não tiver, usa o preço de compra
      double currentPrice = double.tryParse(provider.rates[asset.symbol.replaceAll('-', '')]?['bid'] ?? '0') ?? asset.purchasePrice;
      totalPortfolio += asset.quantity * currentPrice;
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("MINHA CARTEIRA"),
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.refreshCw, size: 20),
            onPressed: () => provider.fetchRates(),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header com Valor Total
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              border: const Border.symmetric(horizontal: BorderSide(color: Colors.white10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("PATRIMÔNIO ESTIMADO", style: TextStyle(fontSize: 10, color: Colors.grey, letterSpacing: 1.5)),
                const SizedBox(height: 8),
                Text(
                  "R\$ ${totalPortfolio.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.greenAccent),
                ),
              ],
            ),
          ),

          // Lista de Ativos
          Expanded(
            child: wallet.isEmpty
                ? const Center(
                    child: Text("Nenhum ativo na carteira.", style: TextStyle(color: Colors.white24)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(15),
                    itemCount: wallet.length,
                    separatorBuilder: (context, index) => const Divider(color: Colors.white10),
                    itemBuilder: (context, index) {
                      final asset = wallet[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const CircleAvatar(
                          backgroundColor: Colors.amber,
                          child: Icon(LucideIcons.landmark, color: Colors.black, size: 20),
                        ),
                        title: Text(asset.symbol.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        subtitle: Text("Qtd: ${asset.quantity}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "R\$ ${(asset.quantity * asset.purchasePrice).toStringAsFixed(2)}",
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            const Text("Preço de Compra", style: TextStyle(color: Colors.white24, fontSize: 10)),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        child: const Icon(LucideIcons.plus, color: Colors.black),
        onPressed: () => _showAddAssetDialog(context, provider),
      ),
    );
  }

  // Formulário para Adicionar Ativo Real
  void _showAddAssetDialog(BuildContext context, AppProvider provider) {
    final symbolController = TextEditingController();
    final quantityController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF121212),
        title: const Text("NOVO ATIVO", style: TextStyle(color: Colors.amber, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: symbolController,
              decoration: const InputDecoration(labelText: "Símbolo (Ex: USD, BTC, PETR4)", labelStyle: TextStyle(fontSize: 12)),
              style: const TextStyle(color: Colors.white),
            ),
            TextField(
              controller: quantityController,
              decoration: const InputDecoration(labelText: "Quantidade", labelStyle: TextStyle(fontSize: 12)),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
            ),
            TextField(
              controller: priceController,
              decoration: const InputDecoration(labelText: "Preço de Compra (R\$)", labelStyle: TextStyle(fontSize: 12)),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("CANCELAR", style: TextStyle(color: Colors.white24)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            onPressed: () {
              if (symbolController.text.isNotEmpty && quantityController.text.isNotEmpty) {
                final newAsset = Asset(
                  symbol: symbolController.text.toUpperCase(),
                  quantity: double.parse(quantityController.text),
                  purchasePrice: double.parse(priceController.text),
                );
                provider.addAsset(newAsset);
                Navigator.pop(context);
              }
            },
            child: const Text("ADICIONAR", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}