import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../cart/my_cart.dart';
import '../../order/my_order.dart';
import '../../profile/profile.dart';
import '../../vegitable/all_vegitables.dart';
import '../../vegitable/provider/product_provider.dart';

class NavigationIndex extends ChangeNotifier {
  int currentIndex = 0;
  List pages = [
    const AllVegitables(),
    const MyCart(),
    const MyOrder(),
    const Profile(),
  ];

  void bottomNav(int value) {
    notifyListeners();
    currentIndex = value;
    notifyListeners();
  }

  void toHomescreen() {
    currentIndex = 0;
    notifyListeners();
  }

  bool connectInternet = true;

  checkInternet() async {
    connectInternet = true;
  }

  showInternetToast(BuildContext context) async {
    connectInternet = true;
    if (context.mounted) {
      Provider.of<ProductProvider>(context, listen: false)
          .getVegitableProduct(context);
    }
  }
}
