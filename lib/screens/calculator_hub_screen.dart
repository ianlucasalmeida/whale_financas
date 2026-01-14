import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'calculators/negotiation_calc.dart';
import 'calculators/fixed_income_calc.dart';

class CalculatorHubScreen extends StatelessWidget {
  const CalculatorHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("FINANCIAL TOOLS")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCalcTile(context, "NEGOCIAÇÃO E EMPRÉSTIMO", "Crédito, parcelas e juros totais", LucideIcons.percent, const NegotiationCalc()),
          _buildCalcTile(context, "TESOURO DIRETO", "Títulos públicos com IR regressivo", LucideIcons.landmark, const FixedIncomeCalc(type: "TESOURO")),
          _buildCalcTile(context, "CDB / LCI / LCA", "Renda fixa privada e bancária", LucideIcons.piggyBank, const FixedIncomeCalc(type: "CDB")),
        ],
      ),
    );
  }

  Widget _buildCalcTile(BuildContext context, String title, String sub, IconData icon, Widget screen) {
    return Card(
      color: Colors.white.withOpacity(0.05),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.amber),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(sub, style: const TextStyle(fontSize: 10, color: Colors.white38)),
        trailing: const Icon(LucideIcons.chevronRight, size: 16),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      ),
    );
  }
}