import 'package:flutter/material.dart';
import 'package:modul_9/calc_model.dart';

class DetailPage extends StatelessWidget {
  final CalculatorModel calculatorModel;

  const DetailPage({super.key, required this.calculatorModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Angka Pertama ${calculatorModel.num1.toString()}'),
            Text('Operasi ${calculatorModel.num2.toString()}'),
            Text('Angka Kedua ${calculatorModel.operation.toString()}'),
            Text('Hasil ${calculatorModel.result.toString()}'),
          ],
        ),
      ),
    );
  }
}
