import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:my_online_shop/app/controllers/main_controller.dart';
import 'package:my_online_shop/app/service/service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../routes/app_pages.dart';
import '../../global_widgets/exit_alart_dialog.dart';

class ProfilePage extends StatelessWidget {
  final MainController controller = Get.find<MainController>();
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Page'),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 102, 178, 240),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Stack(
                children: [
                  Obx(
                    () => CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(
                        controller.userProfile['image'] != '' &&
                                controller.userProfile['image'] != null
                            ? '${Service.baseUrl}${controller.userProfile['image']}'
                            : '${Service.baseUrl}/media/profile_pictures/default_profile_picture.jpg',
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -6,
                    right: -6,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () {
                          controller.picImage();
                        },
                        child: CircleAvatar(
                          backgroundColor: Color.fromARGB(255, 102, 178, 240),
                          radius: 13,
                          child: Icon(Icons.edit, size: 13),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                controller.userProfile['username'] ?? 'Username',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5.0),
              Text(controller.userProfile['email'] ?? ''),
              const SizedBox(height: 10),
              const Divider(height: 0.2, color: Colors.grey),
              const SizedBox(height: 10),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.history),
                        title: const Text('Order History'),
                      ),
                      ListTile(
                        leading: const Icon(Icons.shopping_cart),
                        title: const Text('Cart Items'),
                      ),

                      ListTile(
                        leading: const Icon(Icons.settings),
                        title: const Text('Settings'),
                      ),

                      ListTile(
                        leading: const Icon(Icons.star),
                        title: const Text('Reating'),
                      ),

                      ListTile(
                        leading: const Icon(Icons.exit_to_app),
                        title: const Text('Exit'),
                        onTap: () => exitAlartDialog(context),
                      ),
                      ListTile(
                        onTap: () async {
                          final SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          await prefs.remove('token');
                          Get.offAllNamed(Routes.loginRegisterPage);
                        },
                        leading: const Icon(Icons.logout),
                        title: const Text('Logout'),
                      ),
                    ],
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
