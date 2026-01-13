import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/investment_plan.dart';
import '../models/asset.dart';

class AppProvider extends ChangeNotifier {
  Map<String, dynamic> rates = {};
  List<InvestmentPlan> plans = [];
  List<Asset> wallet = [];
  List<dynamic> news = [];
  bool isLoading = false;

  AppProvider() {
    _init();
  }

  Future<void> _init() async {
    await fetchRates();
    await fetchNews();
    await loadData();
  }

  // Busca de Câmbio Real
  Future<void> fetchRates() async {
    try {
      final response = await http.get(Uri.parse('https://economia.awesomeapi.com.br/last/USD-BRL,EUR-BRL,BTC-BRL'));
      if (response.statusCode == 200) rates = json.decode(response.body);
    } catch (e) { debugPrint("Erro API: $e"); }
    notifyListeners();
  }

  // Busca de Notícias Reais (Usando NewsAPI ou similar)
  Future<void> fetchNews() async {
    try {
      // Exemplo com API pública estável
      final response = await http.get(Uri.parse('https://api.spaceflightnewsapi.net/v4/articles/?limit=10'));
      if (response.statusCode == 200) {
        news = json.decode(response.body)['results'];
      }
    } catch (e) { debugPrint("Erro News: $e"); }
    notifyListeners();
  }

  // Métodos de Adição (Resolvendo o erro de compilação)
  void addPlan(InvestmentPlan plan) {
    plans.add(plan);
    _save();
    notifyListeners();
  }

  void addAsset(Asset asset) {
    wallet.add(asset);
    _save();
    notifyListeners();
  }

  // Persistência no Celular
  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('plans_data', json.encode(plans.map((e) => e.toMap()).toList()));
    await prefs.setString('wallet_data', json.encode(wallet.map((e) => e.toMap()).toList()));
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final pRaw = prefs.getString('plans_data');
    final wRaw = prefs.getString('wallet_data');
    if (pRaw != null) {
      plans = (json.decode(pRaw) as List).map((e) => InvestmentPlan.fromMap(e)).toList();
    }
    if (wRaw != null) {
      wallet = (json.decode(wRaw) as List).map((e) => Asset.fromMap(e)).toList();
    }
    notifyListeners();
  }
}