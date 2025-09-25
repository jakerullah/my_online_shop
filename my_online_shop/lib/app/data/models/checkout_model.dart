import 'package:get/get.dart';

class CheckoutModel {
  final int id;
  final RxBool isChecked;
  CheckoutModel({required this.id, bool isChecked = false})
    : isChecked = isChecked.obs;
}
