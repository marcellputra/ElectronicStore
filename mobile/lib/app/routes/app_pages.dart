import 'package:get/get.dart';
import 'package:mobile/app/modules/main/bindings/main_binding.dart';
import 'package:mobile/app/modules/main/views/main_view.dart';

import '../modules/login/views/login_view.dart';
import '../modules/login/bindings/login_binding.dart';

import '../modules/profile/bindings/change_password_binding.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/bindings/edit_profile_binding.dart';
import '../modules/profile/views/about_view.dart';
import '../modules/profile/views/change_password_view.dart';
import '../modules/profile/views/edit_profile_view.dart';
import '../modules/profile/views/help_view.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/splash/bindings/splash_binding.dart';

import '../modules/register/bindings/register_binding.dart';
import '../modules/register/views/register_view.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

import '../modules/category/views/category_view.dart';
import '../modules/category/bindings/category_binding.dart';

import '../modules/product/views/product_view.dart';
import '../modules/product/bindings/product_binding.dart';
import '../modules/product/bindings/product_detail_binding.dart';
// import 'package:mobile/app/modules/product/views/all_product_view.dart';
import 'package:mobile/app/modules/product/views/product_detail_view.dart';
import '../modules/product/views/popular_product_view.dart';

import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/views/cart_view.dart';

import '../modules/checkout/bindings/checkout_binding.dart';
import '../modules/checkout/views/checkout_view.dart';

import '../modules/order/bindings/order_binding.dart';
import '../modules/order/views/order_view.dart';

import '../modules/order/views/order_detail_view.dart';
import '../modules/order/bindings/order_detail_binding.dart';

import '../modules/payment/views/payment_view.dart';
import '../modules/payment/bindings/payment_binding.dart';

import '../modules/address/bindings/address_binding.dart';
import '../modules/address/views/address_view.dart';

import '../modules/map_picker/bindings/map_picker_binding.dart';
import '../modules/map_picker/views/map_picker_view.dart';

import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),

    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: AppRoutes.main,
      page: () => const MainView(),
      binding: MainBinding(),
    ),

    GetPage(
      name: AppRoutes.cart,
      page: () => const CartView(),
      binding: CartBinding(),
    ),

    GetPage(
      name: AppRoutes.category,
      page: () => const CategoryView(),
      binding: CategoryBinding(),
    ),

    GetPage(
      name: AppRoutes.products,
      page: () => const ProductView(),
      binding: ProductBinding(),
    ),

    GetPage(
      name: AppRoutes.popularProducts,
      page: () => const PopularProductView(),
    ),

    // GetPage(name: AppRoutes.allProduct, page: () => const AllProductView()),
    GetPage(
      name: AppRoutes.productDetail,
      page: () => const ProductDetailView(),
      binding: ProductDetailBinding(),
    ),

    GetPage(
      name: AppRoutes.checkout,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
    ),

    GetPage(
      name: AppRoutes.order,
      page: () => const OrderView(),
      binding: OrderBinding(),
    ),

    GetPage(
      name: AppRoutes.orderDetail,
      page: () => const OrderDetailView(),
      binding: OrderDetailBinding(),
    ),

    GetPage(
      name: AppRoutes.uploadPayment,
      page: () => const PaymentView(),
      binding: PaymentBinding(),
    ),
    GetPage(
      name: AppRoutes.address,
      page: () => const AddressView(),
      binding: AddressBinding(),
    ),

    GetPage(
      name: AppRoutes.mapPicker,
      page: () => const MapPickerView(),
      binding: MapPickerBinding(),
    ),

    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),

    GetPage(
      name: AppRoutes.editProfile,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
    ),

    GetPage(
      name: AppRoutes.changePassword,
      page: () => const ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),

    GetPage(name: AppRoutes.help, page: () => const HelpView()),

    GetPage(name: AppRoutes.about, page: () => const AboutView()),
  ];
}
