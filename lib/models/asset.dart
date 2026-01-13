class Asset {
  final String symbol;
  final double quantity;
  final double purchasePrice;

  Asset({required this.symbol, required this.quantity, required this.purchasePrice});

  Map<String, dynamic> toMap() => {
    'symbol': symbol, 'quantity': quantity, 'purchasePrice': purchasePrice,
  };

  factory Asset.fromMap(Map<String, dynamic> map) => Asset(
    symbol: map['symbol'],
    quantity: map['quantity'],
    purchasePrice: map['purchasePrice'],
  );
}