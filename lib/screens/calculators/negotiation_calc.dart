import 'dart:math';
import 'package:flutter/material.dart';

class NegotiationCalc extends StatefulWidget {
  const NegotiationCalc({super.key});
  @override
  State<NegotiationCalc> createState() => _NegotiationCalcState();
}

class _NegotiationCalcState extends State<NegotiationCalc> {
  final _amount = TextEditingController(text: "500");
  final _rate = TextEditingController(text: "4.99");
  final _installments = TextEditingController(text: "10");

  double installmentValue = 0;
  double totalPaid = 0;
  double totalInterest = 0;

  void _calculate() {
    double p = double.tryParse(_amount.text) ?? 0;
    double i = (double.tryParse(_rate.text) ?? 0) / 100;
    int n = int.tryParse(_installments.text) ?? 0;

    // Fórmula Price: PMT = P * [i(1+i)^n] / [(1+i)^n - 1]
    if (i > 0) {
      installmentValue = p * (i * pow(1 + i, n)) / (pow(1 + i, n) - 1);
      totalPaid = installmentValue * n;
      totalInterest = totalPaid - p;
    } else {
      installmentValue = p / n;
      totalPaid = p;
      totalInterest = 0;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("NEGOCIAÇÃO")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _field("VALOR SOLICITADO (R\$)", _amount),
            _field("TAXA DE JUROS MENSAL (%)", _rate),
            _field("QUANTIDADE DE PARCELAS", _installments),
            const SizedBox(height: 30),
            _resultRow("PARCELA MENSAL:", "R\$ ${installmentValue.toStringAsFixed(2)}", Colors.white),
            _resultRow("TOTAL A PAGAR:", "R\$ ${totalPaid.toStringAsFixed(2)}", Colors.amber),
            _resultRow("TOTAL SÓ DE JUROS:", "R\$ ${totalInterest.toStringAsFixed(2)}", Colors.redAccent),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, minimumSize: const Size(double.infinity, 55)),
              onPressed: _calculate,
              child: const Text("CALCULAR CUSTO TOTAL", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController c) => 
    TextField(controller: c, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: label));

  Widget _resultRow(String label, String val, Color col) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(fontSize: 12)),
      Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: col)),
    ]),
  );
}