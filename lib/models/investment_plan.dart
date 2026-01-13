class InvestmentPlan {
  final String id;
  final String name;
  final double initialAmount;
  final double monthlyContribution;
  final double annualRate;
  final int periodMonths;

  InvestmentPlan({
    required this.id,
    required this.name,
    required this.initialAmount,
    required this.monthlyContribution,
    required this.annualRate,
    required this.periodMonths,
  });

  // Transforma o objeto em um Mapa para salvar no celular
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'initialAmount': initialAmount,
      'monthlyContribution': monthlyContribution,
      'annualRate': annualRate,
      'periodMonths': periodMonths,
    };
  }

  // Transforma o que foi lido do celular de volta em um objeto
  factory InvestmentPlan.fromMap(Map<String, dynamic> map) {
    return InvestmentPlan(
      id: map['id'],
      name: map['name'],
      initialAmount: map['initialAmount'],
      monthlyContribution: map['monthlyContribution'],
      annualRate: map['annualRate'],
      periodMonths: map['periodMonths'],
    );
  }

  // Lógica de cálculo real de juros compostos
  List<double> getProjection() {
    double monthlyRate = (annualRate / 100) / 12;
    List<double> points = [];
    double total = initialAmount;
    for (int i = 0; i <= periodMonths; i++) {
      points.add(total);
      total = (total + monthlyContribution) * (1 + monthlyRate);
    }
    return points;
  }
}