import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_online_shop/app/controllers/main_controller.dart';
import 'package:my_online_shop/app/service/service.dart';

import '../../../data/models/product_model.dart';

class PrductViewPage extends StatelessWidget {
  const PrductViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel product =
        Get.arguments; // Get the index from arguments, default to 0 if not provided
    final MainController controller = Get.find<MainController>();

    /// বর্তমান স্লাইড সূচক
    RxInt currentSlide = 0.obs;

    /// কারাউজেল বদলালে কল করুন
    void onSlideChanged(int idx) => currentSlide.value = idx;

    return Scaffold(
      appBar: AppBar(
        title: Text('Detaile'),
        backgroundColor: Color.fromARGB(255, 102, 178, 240),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Stack(
              children: [
                Icon(Icons.shopping_cart),
                Positioned(
                  right: -8,
                  top: -6,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 102, 178, 240),
                        shape: BoxShape.circle,
                      ),
                      child: Obx(
                        () => Text(
                          controller.cartItems.length.toString(),
                          style: TextStyle(color: Colors.black, fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        centerTitle: true,
        // scrolledUnderElevation: 0,
        // elevation: 0,
        // backgroundColor: Colors.transparent,
        // foregroundColor: Colors.black,
      ),
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 20),
        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(
              const Color.fromARGB(255, 102, 178, 240),
            ),
          ),
          onPressed: () {
            // Add to cart functionality
            Service.addCart(product.id!).then((_) {
              controller.cardFunc();
              controller.totalPrice();
            });
          },
          child: const Text(
            'Add to Cart',
            style: TextStyle(fontSize: 20.0, color: Colors.black),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                //......CarouselSlider ...........
                CarouselSlider.builder(
                  itemCount: product.images!.length,
                  itemBuilder: (_, idx, __) {
                    final slide = product.images![idx];
                    return Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: NetworkImage(
                            "${Service.baseUrl}${slide.image!}",
                          ),
                          // fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        alignment: Alignment.bottomCenter,
                        //  padding: const EdgeInsets.all(8),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.black54,
                          ),

                          child: Obx(
                            () => Text(
                              "${(currentSlide.value + 1).toString()}/${product.images!.length.toString()}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 180,
                    // autoPlay: true,
                    viewportFraction: 1,
                    onPageChanged: (idx, reason) => onSlideChanged(idx),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.70,
                          child: Text(
                            product.name!,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ),
                        Text(
                          '${product.sellingPrice!.toString()} ৳',
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(
                          Icons.favorite,
                          size: 20,
                          color:
                              product.isFavarit == true
                                  ? Colors.red
                                  : Colors.grey,
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              product.reating.toString(),
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  product.description!,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
