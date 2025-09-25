import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';

orderConformDaog(String orderNumber, String totalPrice) {
  Get.defaultDialog(
    title: "Order Successful",
    titleStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    content: Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 16.0, right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Order Number:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(orderNumber),
              const SizedBox(height: 10),
              Text(
                'Total Price:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text("$totalPrice ৳"),
            ],
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: 100,
          child: ElevatedButton(
            style: ButtonStyle(
              foregroundColor: MaterialStateProperty.all(Colors.black),
              backgroundColor: MaterialStateProperty.all(
                const Color.fromARGB(255, 102, 178, 240),
              ),
            ),
            onPressed: () => Get.offAllNamed(Routes.bottomNavigation),
            child: const Text("OK"),
          ),
        ),
      ],
    ),
  );
}
