import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:get_x/features/counter/controller/counter_controller.dart';

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterController());
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.increment();
        },
      ),
      body: Center(
        child: Column(
          children: [
            Obx(() {
              return Text(controller.count.toString());
            }),

            // GetBuilder<CounterController>(
            //   builder: (counterController) => Text(controller.count.toString()),
            // ),
          ],
        ),
      ),
    );
  }
}
