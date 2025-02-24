import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/address_model.dart';
import 'package:aman_mobile/src/features/store/data/models/cart_model.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/add_to_cart_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/cart_checkout_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_address_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/fetch_all_cart_items_usecase.dart';
import 'package:aman_mobile/src/features/store/domain/usecases/update_quantity_usecase.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final AddToCartUsecase addToCartUsecase;
  final FetchAllCartItemsUsecase fetchAllCartItemsUsecase;
  final UpdateQuantityUsecase updateQuantityUsecase;
  final FetchAllAddressUsecase fetchAllAddressUsecase;
  final CartCheckoutUsecase cartCheckoutUsecase;

  CartController({
    required this.addToCartUsecase,
    required this.fetchAllCartItemsUsecase,
    required this.updateQuantityUsecase,
    required this.fetchAllAddressUsecase,
    required this.cartCheckoutUsecase,
  });

  RxBool isBtnLoading = RxBool(false);
  RxBool isLoading = RxBool(true);
  RxBool isLoading2 = RxBool(true);
  RxList<CartModel> cartItems = <CartModel>[].obs;
  RxList<CartModel> checkoutItems = <CartModel>[].obs;
  RxList<AddressModel> addresses = <AddressModel>[].obs;
  RxNum totalAmount = RxNum(0);

  RxString cartItemId = RxString('');

  Future<void> addToCart(String id) async {
    isBtnLoading(true);
    await addToCartUsecase.call(id);
    isBtnLoading(false);
  }

  Future<void> fetchAllCartItems() async {
    cartItems.clear();
    totalAmount(0);
    isLoading(true);
    final result = await fetchAllCartItemsUsecase.call();
    if (result.isNotEmpty) {
      cartItems(result);
      for (var item in cartItems) {
        totalAmount.value += item.totalPrice;
      }
    }
    isLoading(false);
  }

  Future<void> updateQuantity(CartModel product, bool isIncrement) async {
    // Find the product in cart items
    final index = cartItems.indexWhere((item) => item.id == product.id);
    if (index != -1) {
      if (isIncrement && cartItems[index].quantity < 5) {
        cartItems[index].quantity++;
        num price = cartItems[index].price;
        num totalPrice = cartItems[index].totalPrice;
        cartItems[index].totalPrice = totalPrice + price;
        totalAmount.value += price;
        cartItemId(product.id);
        updateQuantityUsecase.call(product.id, cartItems[index].quantity);
      } else if (!isIncrement && cartItems[index].quantity > 1) {
        cartItems[index].quantity--;
        num price = cartItems[index].price;
        num totalPrice = cartItems[index].totalPrice;
        cartItems[index].totalPrice = totalPrice - price;
        totalAmount.value -= price;
        cartItemId(product.id);
        updateQuantityUsecase.call(product.id, cartItems[index].quantity);
      }
      // Force refresh the list
      cartItems.refresh();
    }
  }

  Future<void> fetchAllAddresses() async {
    isLoading2(true);
    final result = await fetchAllAddressUsecase.call();
    if (result.isNotEmpty) addresses(result);
    isLoading2(false);
  }

  Future<void> cartCheckout() async {
    checkoutItems.clear();
    isBtnLoading(true);
    final result = await cartCheckoutUsecase.call();
    if (result.isNotEmpty) {
      checkoutItems.value = result;
      Get.toNamed(AppRouterConstants.checkout);
    }
    isBtnLoading(false);
  }
}
