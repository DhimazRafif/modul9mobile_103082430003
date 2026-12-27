import 'package:flutter/material.dart';
import 'package:modul_9/calc_controller.dart';
import 'package:get/get.dart';
import 'package:modul_9/detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final CalculatorController controller = Get.put(CalculatorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulatorku'),
        actions: [
          IconButton(
            tooltip: 'Hapus Seluruh Riwayat',
            icon: const Icon(Icons.delete),
            onPressed: () {
              if (controller.historyList.isNotEmpty) {
                Get.defaultDialog(
                  title: 'Konfirmasi',
                  middleText: 'Hapus seluruh riwayat perhitungan',
                  textConfirm: 'Hapus',
                  textCancel: 'Batal',
                  confirmTextColor: Colors.white,
                  buttonColor: Colors.red,
                  onConfirm: () {
                    Get.back();
                    controller.clearAllHistory();
                  },
                );
              } else {
                controller.clearAllHistory();
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.num1Controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Pertama',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.pin),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Angka pertama waktu diisi';
                      }
                      if (double.tryParse(val.trim()) == null) {
                        return 'Masukkan format angka yang valid';
                      }
                    },
                  ),
                  TextFormField(
                    controller: controller.num2Controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Kedua',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.pin),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Angka kedua waktu diisi';
                      }
                      if (double.tryParse(val.trim()) == null) {
                        return 'Masukkan format angka yang valid';
                      }
                    },
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOpButton(context, controller, '+', 'Tambah'),
                _buildOpButton(context, controller, '-', 'Kurang'),
                _buildOpButton(context, controller, '*', 'kali'),
                _buildOpButton(context, controller, '/', 'Bagi'),
              ],
            ),
            //History
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Perhitungan',
                  style: TextStyle(fontSize: 16),
                ),
                Obx(() => Text('${controller.historyList.length} item')),
              ],
            ),

            Expanded(
              child: Obx(() {
                if (controller.historyList.isEmpty) {
                  return const Center(child: Text('Belum ada riwayat'));
                }

                return ListView.builder(
                  itemCount: controller.historyList.length,
                  itemBuilder: (context, index) {
                    final item = controller.historyList[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .primaryContainer,
                        child: Text(item.operation),
                      ),
                      title: Text(item.SummaryText),
                      subtitle: Text(item.description, maxLines: 1),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Hapus item ini',
                        onPressed: () => controller.deleteHistory(index),
                      ),
                      onTap: () {
                        Get.to(DetailPage(calculatorModel: item));
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpButton(
    BuildContext context,
    CalculatorController controller,
    String symbol,
    String tooltip,
  ) {
    return Tooltip(
      message: tooltip,
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(minimumSize: const Size(60, 40)),
        onPressed: () => controller.calculate(symbol),
        child: Text(
          symbol,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
