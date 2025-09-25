import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:my_online_shop/app/controllers/main_controller.dart';
import 'package:my_online_shop/app/service/service.dart';

import '../../../routes/app_pages.dart';

// ignore: must_be_immutable
class HomePage extends StatelessWidget {
  final MainController controller = Get.find<MainController>();

  /// বর্তমান স্লাইড সূচক
  RxInt currentSlide = 0.obs;
  RxInt categoryId = 0.obs;

  HomePage({super.key});

  /// কারাউজেল বদলালে কল করুন
  void onSlideChanged(int idx) => currentSlide.value = idx;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,

      //.........body ...........
      body: PopScope(
        child: SafeArea(
          child: CustomScrollView(
            // crossAxisAlignment: CrossAxisAlignment.start,
            slivers: [
              SliverAppBar(
                pinned: true,
                leading: SizedBox(),
                leadingWidth: 15,
                elevation: 0,
                scrolledUnderElevation: 0,
                toolbarHeight: 60,
                // backgroundColor: Colors.pink[50],
                titleSpacing: 0,
                title: SizedBox(
                  height: 30,
                  child: TextField(
                    cursorColor: Colors.grey,
                    controller: controller.searchCTR,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 0,
                      ),
                      isDense: true,
                      hintText: 'Search...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.blueGrey),
                      ),

                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.black54,
                      ),
                      filled: true,
                      fillColor: Colors.white,

                      suffixIcon: TextButton(
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 0,
                          ),
                          minimumSize: const Size(25, 25),
                        ),

                        onPressed: () {
                          // Search action
                          Service.searchData(controller.searchCTR.text).then((
                            value,
                          ) {
                            controller.searchPeoductList.clear();
                            controller.searchPeoductList.addAll(value);
                            Get.toNamed(Routes.searchPage);
                            controller.searchCTR.clear();
                          });
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 2,
                            ),
                            color: Color.fromARGB(255, 102, 178, 240),
                            child: const Text(
                              'Search',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    onPressed: () {
                      // Notification action
                    },
                  ),
                ],
              ),
              // ── SlideBar / Carousel ───────────────
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    //......CarouselSlider ...........
                    Obx(
                      () => CarouselSlider.builder(
                        itemCount: controller.slides.length,
                        itemBuilder: (_, idx, __) {
                          final slide = controller.slides[idx];
                          return Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "${Service.baseUrl}${slide['image']!}",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.black.withOpacity(0.35),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    slide['title']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    slide['subtitel']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        options: CarouselOptions(
                          height: 150,
                          autoPlay: true,
                          viewportFraction: 1,
                          onPageChanged: (idx, reason) => onSlideChanged(idx),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // ডট ইন্ডিকেটর
                    SizedBox(
                      height: 12,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          controller.slides.length,
                          (index) => Obx(() {
                            bool isActive = currentSlide.value == index;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: isActive ? 12 : 8,
                              height: isActive ? 12 : 8,
                              decoration: BoxDecoration(
                                color:
                                    isActive
                                        ? Colors.orange
                                        : Colors.orange.withOpacity(0.4),
                                shape: BoxShape.circle,
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Sticky Row
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyHeaderDelegate(),
              ),

              Obx(
                () => SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  sliver: SliverGrid.builder(
                    itemCount: controller.productList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.7,
                        ),
                    itemBuilder: (_, index) {
                      var f = controller.productList[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 4,
                              color: Colors.grey.shade300,
                              // offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: InkWell(
                          onTap: () {
                            Get.toNamed("/productViewPage", arguments: f);
                          },
                          child: Stack(
                            children: [
                              Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(16),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.network(
                                        '${Service.baseUrl}${f.images![0].image!}',
                                        height: size.width * 0.37,
                                        // width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    child: Text(
                                      f.name!,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Row(
                                      children: [
                                        Text(
                                          "${f.sellingPrice.toString()}৳",
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const Spacer(),
                                        const Icon(
                                          Icons.star,
                                          color: Colors.orange,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          f.reating.toString(),
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                right: 8,
                                top: 8,
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.white,
                                  child: IconButton(
                                    icon: Icon(
                                      Icons.favorite,
                                      size: 16,
                                      color:
                                          f.isFavarit == true
                                              ? Colors.red
                                              : Colors.grey,
                                    ),
                                    onPressed: () {
                                      Service.favarite(f.id!);
                                      controller.productFunc(
                                        controller.catagoryId.value,
                                      );
                                    },
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom SliverPersistentHeaderDelegate for sticky header
class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 178;
  @override
  double get maxExtent => 178;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final MainController controller = Get.find<MainController>();
    return Container(
      color: Colors.white,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See All',
                  style: TextStyle(color: Color((0xFF757575))),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 80,
            child: Obx(
              () => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.categoryList.length,

                itemBuilder: (context, index) {
                  return Obx(
                    () => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),

                      decoration:
                          controller.catagoryId.value == index
                              ? BoxDecoration(
                                color: Colors.grey.withOpacity(.3),
                                borderRadius: BorderRadius.circular(8),
                              )
                              : BoxDecoration(),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () {
                              controller.catagoryId.value = index;
                              controller.productFunc(
                                index == 0
                                    ? 0
                                    : controller.categoryList[index]['id'],
                              );
                            },
                            child:
                                controller.categoryList[index]['image'] == null
                                    ? CircleAvatar(
                                      radius: 24,
                                      backgroundColor: Colors.blue,
                                      child: Text(
                                        'All',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20.0,
                                        ),
                                      ),
                                    )
                                    : CircleAvatar(
                                      radius: 24,
                                      backgroundImage: NetworkImage(
                                        '${Service.baseUrl}${controller.categoryList[index]['image']}',
                                      ),
                                    ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            controller.categoryList[index]['name'],
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // ── Featured Businesses ──────────────
          Row(
            children: [
              const Text(
                'Featured Businesses',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See All',
                  style: TextStyle(color: Color((0xFF757575))),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
