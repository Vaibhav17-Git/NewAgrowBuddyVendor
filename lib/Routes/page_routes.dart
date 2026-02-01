import 'package:get/get.dart';
import 'package:vendorui/Routes/app_routes.dart';
import 'package:vendorui/Views/Auth/login_View.dart';
import 'package:vendorui/Views/Auth/signup_view.dart';
import 'package:vendorui/Views/Auth/vendor_type.dart';
import 'package:vendorui/Views/Navbar/navbar_View.dart';
import 'package:vendorui/Views/Settings/Account/deleteAcc_view.dart';
import 'package:vendorui/Views/Settings/MyShop/myshop_view.dart';
import 'package:vendorui/Views/Settings/Payout/myearning_view.dart';

class AppPages {
  static const INITIAL = AppRoutes.login;

  static final routes = [
    GetPage(
      name: AppRoutes.login, 
      page: ()=> const LoginView()
    ),

    GetPage(
      name: AppRoutes.signup, 
      page: ()=> const SignupView() // Placeholder for SignupView
    ),

    GetPage(
      name: AppRoutes.navbar, 
      page: ()=> const NavbarView() // Placeholder for NavbarView
    ),

    GetPage(
      name: AppRoutes.deleteAccount, 
      page: ()=> const DeleteAccountView() // Placeholder for DeleteAccountView
    ),

    GetPage(
      name: AppRoutes.myshop, 
      page: ()=> const MyShopview() // Placeholder for MyShopview
    ),

    GetPage(
      name: AppRoutes.transaction_log, 
      page: ()=> const MyEarningsView() // Placeholder for Transaction Log View
    ),

    GetPage(
      name: AppRoutes.vendortype, 
      page: ()=> const VendorType() // Placeholder for Vendor Type View
    ),

    
  ];
}