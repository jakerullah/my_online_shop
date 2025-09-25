import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/main_controller.dart';
import '../../../service/service.dart';

class FevoritPage extends StatelessWidget {
  const FevoritPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainController>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Favorite Product"),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 102, 178, 240),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child:
            controller.favoriteItems.isEmpty
                ? Center(
                  child: Text(
                    "You have no favorite Product",
                    style: TextStyle(fontSize: 20.0),
                  ),
                )
                : GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Get.toNamed(
                          "/productViewPage",
                          arguments: controller.favoriteItems[index],
                        );
                      },
                      child: Card(
                        color: Colors.white,
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(16),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.network(
                                  "${Service.baseUrl}${controller.favoriteItems[index].images![0].image!}",
                                  fit: BoxFit.cover,
                                  height:
                                      MediaQuery.of(context).size.width * 0.37,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: Text(
                                controller.favoriteItems[index].name!,
                                style: TextStyle(fontSize: 16),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 4.0,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    '${controller.favoriteItems[index].sellingPrice}৳',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.green,
                                    ),
                                  ),
                                  Spacer(),
                                  const Icon(
                                    Icons.star,
                                    color: Colors.orange,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    controller.favoriteItems[index].reating
                                        .toString(),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  itemCount: controller.favoriteItems.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                ),
      ),
    );
  }
}
