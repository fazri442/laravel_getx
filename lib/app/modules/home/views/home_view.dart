import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomeView'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Text('HomeView is working', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.toNamed('/counter'),
              child: Text('go to counter'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.toNamed('/form-page'),
              //onPressed: ()=> Get.to( ()=>formpageview() );
              child: Text('go to form page'),
            ),
          ],
        ),
      ),
    );
  }
}
