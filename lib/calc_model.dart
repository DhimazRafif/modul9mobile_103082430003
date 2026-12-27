class CalculatorModel {
  final double num1;
  final double num2;
  final String operation;
  final double result;

  CalculatorModel({
    required this.num1,
    required this.num2,
    required this.operation,
    required this.result,
  });

  String get operationName {
    switch (operation) {
      case '+':
        return 'penjumlahan';
      case '-':
        return 'pengurangan';
      case '*':
        return 'perkalian';
      case '/':
        return 'pembagian';
      default:
        return 'perhitungan';
    }
  }

  String get SummaryText => '$num1 $operation $num2 = $result';
  String get description =>
      'Hasil $operationName antara $num1 dan $num2 adalah $result';
}
