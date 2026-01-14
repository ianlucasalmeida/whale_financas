import 'dart:math';
import 'package:flutter/material.dart';

class FixedIncomeCalc extends StatefulWidget {
  final String type;
  const FixedIncomeCalc({super.key, required this.type});
  @override
  State<FixedIncomeCalc> createState() => _FixedIncomeCalcState();
}

class _FixedIncomeCalcState extends State<FixedIncomeCalc> {
  final _initial = TextEditingController(text: "1000");
  final _months = TextEditingController(text: "12");
  final _annualRate = TextEditingController(text: "11.75"); // Selic/CDI

  double netTotal = 0;
  double taxPaid = 0;

  void _calculate() {
    double p = double.tryParse(_initial.text) ?? 0;
    double t = double.tryParse(_months.text) ?? 0;
    double i = (double.tryParse(_annualRate.text) ?? 0) / 100;
    
    // M = P * (1 + i)^(t/12)
    double gross = p * pow(1 + i, t / 12);
    double profit = gross - p;

    // Alíquota IR Regressiva
    double irRate = 0.225;
    double days = t * 30;
    if (days > 720) irRate = 0.15;
    else if (days > 360) irRate = 0.175;
    else if (days > 180) irRate = 0.20;

    taxPaid = profit * irRate;
    netTotal = gross - taxPaid;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text(widget.type)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _field("APORTE INICIAL", _initial),
            _field("PRAZO (MESES)", _months),
            _field("TAXA ANUAL (%)", _annualRate),
            const SizedBox(height: 30),
            _resultRow("VALOR LÍQUIDO:", "R\$ ${netTotal.toStringAsFixed(2)}", Colors.greenAccent),
            _resultRow("IMPOSTO DE RENDA:", "- R\$ ${taxPaid.toStringAsFixed(2)}", Colors.redAccent),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, minimumSize: const Size(double.infinity, 55)),
              onPressed: _calculate,
              child: const Text("SIMULAR RENDIMENTO"),
            )
          ],
        ),
      ),
    );
  }

  Widget _field(String l, TextEditingController c) => TextField(controller: c, decoration: InputDecoration(labelText: l));
  Widget _resultRow(String l, String v, Color c) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l), Text(v, style: TextStyle(color: c, fontWeight: FontWeight.bold))]);
}