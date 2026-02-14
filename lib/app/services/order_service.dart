import 'package:flutter/material.dart';
import 'package:vegipak/app/model/order/my_order_model.dart';
import '../model/cart/cart_model.dart';
import '../model/product/product_model.dart';
import '../model/user/area_model.dart';

class OrderService {
  Future<dynamic> createOrder({required MyOrderModel model}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {'status': 'Success'};
  }

  Future<List<MyOrderModel>?> getMyOrders({
    required BuildContext context,
    required String currentDate,
    required String lastWeekDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final now = DateTime.now().toIso8601String();
    final potato = ProductModel(
      id: 1,
      englishName: 'Potato',
      urduName: 'آلو',
      description: 'Fresh potatoes',
      unit: 'Kg',
      regularPrice: 80,
      salePrice: 60,
      imageUrl: 'assets/images/vegi/potato.png',
      status: 1,
      createAt: now,
      updateAt: now,
    );
    final tomato = ProductModel(
      id: 2,
      englishName: 'Tomato',
      urduName: 'ٹماٹر',
      description: 'Fresh red tomatoes',
      unit: 'Kg',
      regularPrice: 120,
      salePrice: 100,
      imageUrl: 'assets/images/vegi/carrot.png',
      status: 1,
      createAt: now,
      updateAt: now,
    );
    final onion = ProductModel(
      id: 3,
      englishName: 'Onion',
      urduName: 'پیاز',
      description: 'Fresh onions',
      unit: 'Kg',
      regularPrice: 100,
      salePrice: 80,
      imageUrl: 'assets/images/vegi/potato.png',
      status: 1,
      createAt: now,
      updateAt: now,
    );

    return [
      MyOrderModel(
        id: 101,
        userId: 1,
        phone: '03001234567',
        areaId: 1,
        address: 'Model Town, Lahore',
        note: 'Please deliver before 5 PM',
        status: 'Delivered',
        total: 220,
        createdAt: DateTime.now().subtract(const Duration(days: 3)).toIso8601String(),
        updatedAt: now,
        cartItems: [
          CartModel(
            id: 1,
            orderId: 101,
            productId: 1,
            productPrice: 60,
            quantity: 2,
            product: potato,
          ),
          CartModel(
            id: 2,
            orderId: 101,
            productId: 2,
            productPrice: 100,
            quantity: 1,
            product: tomato,
          ),
        ],
      ),
      MyOrderModel(
        id: 102,
        userId: 1,
        phone: '03001234567',
        areaId: 2,
        address: 'Gulberg, Lahore',
        note: '',
        status: 'Pending',
        total: 240,
        createdAt: DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
        updatedAt: now,
        cartItems: [
          CartModel(
            id: 3,
            orderId: 102,
            productId: 3,
            productPrice: 80,
            quantity: 3,
            product: onion,
          ),
        ],
      ),
    ];
  }

  Future<AreaModel?> districtAreas() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return AreaModel(
      districtAreas: [
        DistrictAreas(id: 1, cityDistrictId: 1, name: 'Model Town'),
        DistrictAreas(id: 2, cityDistrictId: 1, name: 'Gulberg'),
        DistrictAreas(id: 3, cityDistrictId: 1, name: 'DHA Phase 5'),
        DistrictAreas(id: 4, cityDistrictId: 1, name: 'Johar Town'),
        DistrictAreas(id: 5, cityDistrictId: 1, name: 'Bahria Town'),
        DistrictAreas(id: 6, cityDistrictId: 1, name: 'Garden Town'),
        DistrictAreas(id: 7, cityDistrictId: 1, name: 'Township'),
        DistrictAreas(id: 8, cityDistrictId: 1, name: 'Iqbal Town'),
      ],
    );
  }
}
