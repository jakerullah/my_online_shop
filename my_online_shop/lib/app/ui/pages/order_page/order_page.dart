import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:my_online_shop/app/controllers/main_controller.dart';

import '../../../service/service.dart';
import '../../global_widgets/costom_form_fild.dart';
import '../../global_widgets/order_conform_alart.dart';

// ignore: must_be_immutable
class OrderPage extends StatelessWidget {
  OrderPage({super.key});
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController phonecontroller = TextEditingController();
  final TextEditingController streetcontroller = TextEditingController();
  final TextEditingController citycontroller = TextEditingController();
  final TextEditingController zipcontroller = TextEditingController();
  final TextEditingController countrycontroller = TextEditingController();
  final controller = Get.find<MainController>();
  RxString deliveryPlace = 'Home'.obs;
  RxBool addressView = true.obs;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: false,
      // extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Order Page'),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 102, 178, 240),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                Obx(
                  () =>
                      addressView.value == true
                          ? TextButton(
                            style: ButtonStyle(
                              foregroundColor: MaterialStateProperty.all(
                                Colors.black,
                              ),
                              backgroundColor: MaterialStateProperty.all(
                                const Color.fromARGB(255, 102, 178, 240),
                              ),
                            ),
                            onPressed: () {
                              addressView.value = false;
                            },
                            child: Text("Add Address"),
                          )
                          : Form(
                            key: _formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CostomFormFild(
                                  controller: namecontroller,
                                  labelText: 'Name',
                                  hintText: 'Enter your name',

                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your name';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 10),
                                CostomFormFild(
                                  controller: phonecontroller,
                                  labelText: 'Phone',
                                  hintText: 'Enter your phone number',

                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your phone number';
                                    }
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 10),
                                CostomFormFild(
                                  controller: streetcontroller,
                                  labelText: 'Street',
                                  hintText: 'Enter your street address',

                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your street address';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 10),
                                CostomFormFild(
                                  controller: citycontroller,
                                  labelText: 'City',
                                  hintText: 'Enter your city',

                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your city';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 10),
                                CostomFormFild(
                                  controller: zipcontroller,
                                  labelText: 'Zip Code',
                                  hintText: 'Enter your zip code',

                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your zip code';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 10),
                                CostomFormFild(
                                  controller: countrycontroller,
                                  labelText: 'Country',
                                  hintText: 'Enter your country',

                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your country';
                                    }
                                    return null;
                                  },
                                ),

                                SizedBox(height: 20),
                                Text(
                                  "Delivery place",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Obx(
                                          () => Radio(
                                            value: 'Home',
                                            groupValue: deliveryPlace.value,
                                            onChanged: (value) {
                                              deliveryPlace.value = value!;
                                            },
                                          ),
                                        ),
                                        Text('Home'),
                                      ],
                                    ),
                                    SizedBox(width: 20),
                                    Row(
                                      children: [
                                        Obx(
                                          () => Radio(
                                            value: 'Office',
                                            groupValue: deliveryPlace.value,
                                            onChanged: (value) {
                                              deliveryPlace.value = value!;
                                            },
                                          ),
                                        ),
                                        Text('Office'),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                ),
                ListView.builder(
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Image.network(
                        '${Service.baseUrl}${controller.orderList[index]['image']}',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        controller.orderList[index]['product_name'] ??
                            'No Name',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        'Quantity: ${controller.orderList[index]['quantity'].toString()}',
                      ),
                      trailing: Text(
                        '${controller.orderList[index]['price'].toString()}৳',
                        style: TextStyle(fontSize: 16),
                      ),
                    );
                  },
                  itemCount: controller.orderList.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                ),
                SizedBox(height: 20),

                ElevatedButton(
                  style: ButtonStyle(
                    foregroundColor: MaterialStateProperty.all(Colors.black),
                    backgroundColor: MaterialStateProperty.all(
                      const Color.fromARGB(255, 102, 178, 240),
                    ),
                  ),
                  onPressed: () {
                    if (addressView.value == true) {
                      Get.snackbar('Error', 'Please add your address');
                      return;
                    }
                    if (_formKey.currentState!.validate()) {
                      Service.order(
                        controller.orderProductsId,
                        controller.totalPriceValue.value,
                        deliveryPlace.value,
                        namecontroller.text,
                        phonecontroller.text,
                        streetcontroller.text,
                        citycontroller.text,
                        zipcontroller.text,
                        countrycontroller.text,
                      ).then((value) {
                        orderConformDaog(
                          value["order"]["order_number"],
                          value["order"]["total_amount"],
                        );
                        namecontroller.clear();
                        phonecontroller.clear();
                        streetcontroller.clear();
                        citycontroller.clear();
                        zipcontroller.clear();
                        countrycontroller.clear();
                        controller.cardFunc();
                        controller.totalPriceValue.value = 0.0;
                      });
                    }
                  },
                  child: const Text('Submit Order'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
