import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../providers/app_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("WHALE TERMINAL"),
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.refreshCw, size: 20),
            onPressed: () => provider.fetchRates(),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await provider.fetchRates();
          await provider.fetchNews();
        },
        color: Colors.amber,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          children: [
            // --- TICKER TAPE (Faixa de Mercado) ---
            _buildTickerTape(provider),
            
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("PRINCIPAIS INDICADORES", 
                style: TextStyle(color: Colors.white24, fontSize: 10, letterSpacing: 2)),
            ),

            // --- GRIDs DE PREÇO ---
            _priceRow("DÓLAR COMERCIAL", provider.rates['USDBRL']),
            _priceRow("EURO", provider.rates['EURBRL']),
            _priceRow("BITCOIN", provider.rates['BTCBRL']),

            const SizedBox(height: 20),

            // --- SEÇÃO DE NOTÍCIAS REAIS ---
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  Icon(LucideIcons.newspaper, color: Colors.amber, size: 16),
                  SizedBox(width: 8),
                  Text("LATEST HEADLINES", 
                    style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
            ),
            
            // Lista de notícias vindo do Provider
            if (provider.news.isEmpty)
              const Center(child: Padding(
                padding: EdgeInsets.all(20.0),
                child: CircularProgressIndicator(color: Colors.white10),
              ))
            else
              ...provider.news.map((item) => _buildNewsTile(item)).toList(),
          ],
        ),
      ),
    );
  }

  // Widget para a faixa de preços horizontal (estilo Bolsa)
  Widget _buildTickerTape(AppProvider provider) {
    return Container(
      height: 40,
      decoration: const BoxDecoration(
        color: Color(0xFF111111),
        border: Border.symmetric(horizontal: BorderSide(color: Colors.white10)),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _tickerItem("IBOV", "+1.24%", Colors.greenAccent),
          _tickerItem("WRLD11", "-0.45%", Colors.redAccent),
          _tickerItem("S&P 500", "+0.12%", Colors.greenAccent),
          _tickerItem("NASDAQ", "+0.89%", Colors.greenAccent),
        ],
      ),
    );
  }

  Widget _tickerItem(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontSize: 10, color: Colors.grey)),
          Text(value, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // Widget de Preço ( Bloomberg Style)
  Widget _priceRow(String title, dynamic data) {
    if (data == null) return const LinearProgressIndicator(color: Colors.white10);
    
    double variation = double.tryParse(data['pctChange'] ?? '0') ?? 0;
    Color varColor = variation >= 0 ? Colors.greenAccent : Colors.redAccent;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 1, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A),
        border: Border(left: BorderSide(color: Colors.amber, width: 2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey, fontSize: 10)),
              const SizedBox(height: 4),
              Text(data['name'] ?? "", style: const TextStyle(fontSize: 12, color: Colors.white70)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("R\$ ${data['bid']}", 
                style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold)),
              Text("${variation > 0 ? '+' : ''}$variation%", 
                style: TextStyle(fontSize: 12, color: varColor, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  // Widget de Notícia Individual
  Widget _buildNewsTile(dynamic item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item['title']?.toUpperCase() ?? "NO TITLE",
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(item['news_site'] ?? "MARKET SOURCE", 
                style: const TextStyle(color: Colors.amber, fontSize: 10, fontWeight: FontWeight.bold)),
              const Text("READ MORE >", style: TextStyle(color: Colors.white24, fontSize: 9)),
            ],
          ),
        ],
      ),
    );
  }
}