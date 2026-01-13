import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/app_provider.dart';
import '../models/investment_plan.dart';

class InvestmentPlannerScreen extends StatelessWidget {
  const InvestmentPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plans = context.watch<AppProvider>().plans;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("EVOLUÇÃO"), backgroundColor: Colors.black),
      body: plans.isEmpty 
        ? const Center(child: Text("Nenhum plano ativo."))
        : ListView.builder(
            itemCount: plans.length,
            itemBuilder: (context, i) => _PlanCard(plan: plans[i]),
          ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () => _showForm(context),
      ),
    );
  }

  void _showForm(BuildContext context) {
    final nameCtl = TextEditingController();
    final initialCtl = TextEditingController();
    final monthlyCtl = TextEditingController();
    final rateCtl = TextEditingController();
    final monthsCtl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A1A1A),
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("NOVA ESTRATÉGIA", style: TextStyle(color: Colors.amber, fontSize: 18)),
            TextField(controller: nameCtl, decoration: const InputDecoration(labelText: "Nome do Objetivo")),
            TextField(controller: initialCtl, decoration: const InputDecoration(labelText: "Investimento Inicial (R\$)"), keyboardType: TextInputType.number),
            TextField(controller: monthlyCtl, decoration: const InputDecoration(labelText: "Aporte Mensal (R\$)"), keyboardType: TextInputType.number),
            TextField(controller: rateCtl, decoration: const InputDecoration(labelText: "Taxa Anual (%)"), keyboardType: TextInputType.number),
            TextField(controller: monthsCtl, decoration: const InputDecoration(labelText: "Prazo (Meses)"), keyboardType: TextInputType.number),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, minimumSize: const Size(double.infinity, 50)),
              onPressed: () {
                final plan = InvestmentPlan(
                  id: DateTime.now().toString(),
                  name: nameCtl.text,
                  initialAmount: double.parse(initialCtl.text),
                  monthlyContribution: double.parse(monthlyCtl.text),
                  annualRate: double.parse(rateCtl.text),
                  periodMonths: int.parse(monthsCtl.text),
                );
                context.read<AppProvider>().addPlan(plan);
                Navigator.pop(context);
              },
              child: const Text("CRIAR E MONITORAR", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final InvestmentPlan plan;
  const _PlanCard({required this.plan});

  @override
  Widget build(BuildContext context) {
    final projection = plan.getProjection(); // Lógica real de juros compostos
    return Card(
      color: Colors.white10,
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(plan.name, style: const TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 120,
              child: LineChart(LineChartData(
                lineBarsData: [LineChartBarData(
                  spots: projection.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList(),
                  color: Colors.greenAccent,
                  isCurved: true,
                  dotData: const FlDotData(show: false),
                )],
                titlesData: const FlTitlesData(show: false),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
              )),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("TOTAL PROJETADO:"),
                Text("R\$ ${projection.last.toStringAsFixed(2)}", style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}