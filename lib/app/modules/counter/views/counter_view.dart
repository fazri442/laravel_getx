import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterView extends GetView<CounterController> {
  const CounterView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CounterView'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Text('CounterView is working', style: TextStyle(fontSize: 20)),
            Obx(
              () => Text(
                'Counter: ${controller.hitung.toString()}',
                style: TextStyle(fontSize: controller.hitung.toDouble()),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => controller.increment(),
              child: const Text('Tambah'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => controller.kurang(),
              child: const Text('Kurang'),
            ),
          ],
        ),
      ),
    );
  }
}
