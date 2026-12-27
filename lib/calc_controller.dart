import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:modul_9/calc_model.dart';

class CalculatorController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  final RxList<CalculatorModel> historyList = <CalculatorModel>[].obs;

  void calculate(String operation) {
    if (!formKey.currentState!.validate()) return;

    final double? num1 = double.tryParse(num1Controller.text.trim());
    final double? num2 = double.tryParse(num2Controller.text.trim());

    if (num1 == null || num2 == null) {
      Get.snackbar(
        'Input Tidak Valid',
        'Masukan Format yang valid',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    double result = 0;
    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        result = num1 / num2;
        break;
    }
    final newCalculation = CalculatorModel(
      num1: num1,
      num2: num2,
      operation: operation,
      result: result,
    );

    historyList.insert(0, newCalculation);
    Get.snackbar(
      'Perhitungan Berhasil',
      newCalculation.SummaryText,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.teal,
      colorText: Colors.white,
    );
  }

  void clearAllHistory() {
    if (historyList.isEmpty) {
      Get.snackbar(
        'Informasi',
        'Riwayat Perhitungan masih kosong',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.blueGrey,
        colorText: Colors.white,
      );
      return;
    }
    historyList.clear();
    Get.snackbar(
      'Riwayat dibersihkan',
      'Seluruh riwayat berhasil dihapus',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.teal,
      colorText: Colors.white,
    );
  }

  void deleteHistory(int index) {
    final removed = historyList.removeAt(index);
    Get.snackbar(
      'Riwayat dihapus',
      'Riwayat "${removed.SummaryText}" telah dihapus',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.teal,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.onClose();
  }
}
