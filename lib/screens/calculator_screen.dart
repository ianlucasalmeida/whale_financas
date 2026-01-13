import 'package:flutter/material.dart';
import '../models/investment_plan.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _initial = TextEditingController(text: "1000");
  final _monthly = TextEditingController(text: "500");
  final _rate = TextEditingController(text: "12");
  final _months = TextEditingController(text: "60");
  double _result = 0;

  void _calculate() {
    final tempPlan = InvestmentPlan(
      id: "temp",
      name: "Temp",
      initialAmount: double.parse(_initial.text),
      monthlyContribution: double.parse(_monthly.text),
      annualRate: double.parse(_rate.text),
      periodMonths: int.parse(_months.text),
    );
    setState(() => _result = tempPlan.getProjection().last);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("TERMINAL CALC")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildInput("INVESTIMENTO INICIAL (R\$)", _initial),
          _buildInput("APORTE MENSAL (R\$)", _monthly),
          _buildInput("TAXA ANUAL (%)", _rate),
          _buildInput("PRAZO (MESES)", _months),
          const SizedBox(height: 40),
          const Text("TOTAL ESTIMADO AO FINAL:", style: TextStyle(color: Colors.white24, fontSize: 10)),
          Text("R\$ ${_result.toStringAsFixed(2)}", 
            style: const TextStyle(color: Colors.greenAccent, fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 40),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, minimumSize: const Size(double.infinity, 50)),
            onPressed: _calculate,
            child: const Text("SIMULAR AGORA", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label, labelStyle: const TextStyle(color: Colors.amber, fontSize: 10)),
    );
  }
}