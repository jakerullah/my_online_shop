// ignore_for_file: collection_methods_unrelated_type

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_online_shop/app/data/models/checkout_model.dart';
import 'package:my_online_shop/app/data/models/product_model.dart';
import 'package:my_online_shop/app/service/service.dart';
import 'package:image_picker/image_picker.dart';

class MainController extends GetxController {
  final RxList<Map> categoryList = <Map>[].obs;
  final RxList<ProductModel> productList = <ProductModel>[].obs;
  final RxList<ProductModel> searchPeoductList = <ProductModel>[].obs;
  final RxList<Map> cartItems = <Map>[].obs;
  final RxList<ProductModel> favoriteItems = <ProductModel>[].obs;
  RxDouble totalPriceValue = 0.00.obs;
  final RxList<Map> slides = <Map>[].obs;
  final RxList<CheckoutModel> chakoutlist = <CheckoutModel>[].obs;
  final RxList<Map> orderList = <Map>[].obs;
  final RxMap userProfile = <String, dynamic>{}.obs;
  final List orderProductsId = [];
  RxInt catagoryId = 0.obs;
  final TextEditingController searchCTR = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    catagoryFunc();
    productFunc(0);
    cardFunc();
    fetchSlides();
    fetchUserProfile();
  }

  // profile fetch
  void fetchUserProfile() async {
    try {
      final data = await Service.userProfile();
      userProfile.clear();
      userProfile.addAll(data);
      print("User profile loaded: $userProfile");
    } catch (error) {
      print("Error fetching user profile: $error");
    }
  }

  // Fetching slides data
  Future<void> fetchSlides() async {
    try {
      final data = await Service.bunner();
      slides.clear();
      for (var slide in data) {
        slides.add(slide);
      }
      print("Slides loaded: $slides");
    } catch (error) {
      print("Error fetching slides: $error");
    }
  }

  // Fetching categories and products
  Future<void> catagoryFunc() async {
    final data = await Service.catagory();
    categoryList.clear();
    categoryList.add({"image": null, "name": "All"});
    for (var i = 0; i < data.length; i++) {
      categoryList.add(data[i]);
    }
  }

  // Fetching products
  Future<void> productFunc(int id) async {
    List<ProductModel> data = await Service.product(id);
    productList.clear();
    productList.addAll(data);
    favoriteFunc();
  }

  // Fetching cart items
  void cardFunc() async {
    Service.cartList()
        .then((data) {
          cartItems.clear();
          for (var item in data) {
            cartItems.add(item);
          }
          totalPrice();
          print("Cart items loaded: $cartItems");
        })
        .catchError((error) {
          print("Error fetching cart items: $error");
        });
  }

  // Fetching favorite items
  void favoriteFunc() async {
    List<ProductModel> data = await Service.favaritProduct();
    favoriteItems.clear();
    if (data.isNotEmpty) {
      favoriteItems.addAll(data);
    }
    print("Favorite items loaded: $favoriteItems");
  }

  // Calculating total price of cart items
  void totalPrice() {
    double total = 0.0;

    for (int i = 0; i < cartItems.length; i++) {
      if (chakoutlist[i].isChecked.value == true) {
        total +=
            double.parse(cartItems[i]['price'].toString()) *
            int.parse(cartItems[i]['quantity'].toString());
      }
      totalPriceValue.value = total;
    }
  }

  // Removing an item from the cart
  void checkoutFunc() {
    for (int i = 0; i < cartItems.length; i++) {
      chakoutlist.add(CheckoutModel(id: cartItems[i]['id'], isChecked: false));
    }
  }

  // Ordering items
  void orderFunc() {
    orderList.clear();
    orderProductsId.clear();
    for (int i = 0; i < cartItems.length; i++) {
      if (chakoutlist[i].isChecked.value == true) {
        orderList.add(cartItems[i]);
        orderProductsId.add(cartItems[i]['id']);
      }
      print("Order items: $orderList");
      print("Order product IDs: $orderProductsId");
    }
  }

  //profilu picture update
  void picImage() async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      try {
        await Service.updateProfile(image.path);
        fetchUserProfile();
        print("Profile updated: $userProfile");
      } catch (error) {
        print("Error updating profile: $error");
      }
    }
  }
}
