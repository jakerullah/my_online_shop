import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_online_shop/app/controllers/main_controller.dart';
import 'package:my_online_shop/app/routes/app_pages.dart';
import 'package:my_online_shop/app/service/service.dart';

class CartPage extends StatelessWidget {
  final controller = Get.put(MainController());

  CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.cardFunc();
    controller.checkoutFunc(); // Initialize checkout list
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10.0),
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                () => Text(
                  "subtotal = ${controller.totalPriceValue.value.toString()} ৳",
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              ElevatedButton(
                style: ButtonStyle(
                  foregroundColor: MaterialStateProperty.all(Colors.black),
                  backgroundColor: MaterialStateProperty.all(
                    const Color.fromARGB(255, 102, 178, 240),
                  ),
                ),
                onPressed: () {
                  controller.orderFunc();
                  if (controller.orderProductsId.isEmpty) {
                    Get.snackbar(
                      "No item selected",
                      "Please select at least one item to checkout.",

                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                    );
                    return; // Exit the function if no items are selected
                  } else {
                    Get.toNamed(Routes.orderPage);
                  }
                },
                child: const Text('Checkout', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        title: const Text('Cart'),
        centerTitle: true,
        scrolledUnderElevation: 0,
        elevation: 0,

        backgroundColor: Color.fromARGB(255, 102, 178, 240),
        foregroundColor: Colors.black,
      ),
      body: Obx(
        () => SingleChildScrollView(
          child: Column(
            children: [
              ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.all(8.0),
                    leading: SizedBox(
                      width: 100,
                      child: Row(
                        children: [
                          Obx(
                            () => Checkbox(
                              value:
                                  controller.chakoutlist[index].isChecked.value,
                              onChanged: (value) {
                                controller.chakoutlist[index].isChecked.value =
                                    value ?? false;
                                controller.totalPrice();
                              },
                            ),
                          ),
                          Image.network(
                            '${Service.baseUrl}${controller.cartItems[index]['image']}',
                            width: 50,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 18),
                        Text(
                          "${controller.cartItems[index]['product_name']}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '\$${controller.cartItems[index]['price'].toString()}',
                              style: TextStyle(fontSize: 16),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.remove),
                                  onPressed: () {
                                    Service.removeCart(
                                      controller.cartItems[index]['product_id'],
                                    ).then((_) {
                                      controller.cardFunc();
                                    });
                                  },
                                ),
                                Obx(
                                  () => Text(
                                    controller.cartItems[index]['quantity']!
                                        .toString(),
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.add),
                                  onPressed: () {
                                    Service.addCart(
                                      controller.cartItems[index]['product_id'],
                                    ).then((_) {
                                      controller.cardFunc();
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                itemCount: controller.cartItems.length,
                shrinkWrap: true,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
