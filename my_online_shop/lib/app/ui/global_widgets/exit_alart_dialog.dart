import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

exitAlartDialog(context) {
  Get.defaultDialog(
    title: "EXIT APP",
    content: Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(10.0),
          child: Text('Do you really want to exit from the App'),
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text("No"),
            ),
            ElevatedButton(
              onPressed: () => SystemNavigator.pop(),
              child: const Text("Yes"),
            ),
          ],
        ),
      ],
    ),
  );
}
