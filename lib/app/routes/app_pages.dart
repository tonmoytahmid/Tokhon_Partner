import 'package:get/get.dart';
import 'package:ridedriver/app/modules/addprofile/bindings/addprofile_bindings.dart';
import 'package:ridedriver/app/modules/addprofile/views/addprofile_view.dart';

import '../modules/addtowallet/bindings/addtowallet_binding.dart';
import '../modules/addtowallet/views/addtowallet_view.dart';
import '../modules/addvehicle/bindings/addvehicle_binding.dart';
import '../modules/addvehicle/views/addvehicle_view.dart';
import '../modules/bidResponse/bindings/bid_response_binding.dart';
import '../modules/bidResponse/views/bid_response_view.dart';
import '../modules/chat/views/chat_view.dart';
import '../modules/confirmride/bindings/confirmride_binding.dart';
import '../modules/confirmride/views/confirmride_view.dart';
import '../modules/editprofile/bindings/editprofile_binding.dart';
import '../modules/editprofile/views/editprofile_view.dart';
import '../modules/finishride/bindings/finishride_binding.dart';
import '../modules/finishride/views/finishride_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/htmlcontent/bindings/htmlcontent_binding.dart';
import '../modules/htmlcontent/views/htmlcontent_view.dart';
import '../modules/inbox/bindings/inbox_binding.dart';
import '../modules/inbox/views/inbox_view.dart';
import '../modules/manualPayment/bindings/manual_payment_binding.dart';
import '../modules/manualPayment/views/manual_payment_view.dart';
import '../modules/myaccount/bindings/myaccount_binding.dart';
import '../modules/myaccount/views/myaccount_view.dart';
import '../modules/myride/bindings/myride_binding.dart';
import '../modules/myride/views/myride_view.dart';
import '../modules/myvehicle/bindings/myvehicle_binding.dart';
import '../modules/myvehicle/views/myvehicle_view.dart';
import '../modules/otpverify/bindings/otpverify_binding.dart';
import '../modules/otpverify/views/otpverify_view.dart';
import '../modules/payment/bindings/payment_binding.dart';
import '../modules/payment/views/payment_view.dart';
import '../modules/publish/bindings/publish_binding.dart';
import '../modules/publish/views/publish_view.dart';
import '../modules/rideDetails/bindings/ride_details_binding.dart';
import '../modules/rideDetails/views/ride_details_view.dart';
import '../modules/ridelist/bindings/ridelist_binding.dart';
import '../modules/ridelist/views/ridelist_view.dart';
import '../modules/search/bindings/search_binding.dart';
import '../modules/search/views/search_view.dart';
import '../modules/signup/bindings/signup_binding.dart';
import '../modules/signup/views/signup_view.dart';
import '../modules/splashscreen/bindings/splashscreen_binding.dart';
import '../modules/splashscreen/views/splashscreen_view.dart';
import '../modules/vehicleinfo/bindings/vehicleinfo_binding.dart';
import '../modules/vehicleinfo/views/vehicleinfo_view.dart';
import '../modules/viewride/bindings/viewride_binding.dart';
import '../modules/viewride/views/viewride_view.dart';
import '../modules/wallet/bindings/wallet_binding.dart';
import '../modules/wallet/views/wallet_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const intial = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.OTPVERIFY,
      page: () => const OtpverifyView(),
      binding: OtpverifyBinding(),
    ),
    GetPage(
      name: _Paths.MYRIDE,
      page: () => const MyrideView(),
      binding: MyrideBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH,
      page: () => const SearchView(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: _Paths.PUBLISH,
      page: () => const PublishView(),
      binding: PublishBinding(),
    ),
    GetPage(
      name: _Paths.INBOX,
      page: () => const InboxView(),
      binding: ChatBinding(),
    ),
    GetPage(
      name: _Paths.CHAT,
      page: () => const ChatView(),
      binding: ChatBinding(),
    ),
    GetPage(
      name: _Paths.MYACCOUNT,
      page: () => const MyaccountView(),
      binding: MyaccountBinding(),
    ),
    GetPage(
      name: _Paths.RIDELIST,
      page: () => const RidelistView(),
      binding: RidelistBinding(),
    ),
    GetPage(
      name: _Paths.RIDE_DETAILS,
      page: () => const RideDetailsView(),
      binding: RideDetailsBinding(),
    ),
    GetPage(
      name: _Paths.CONFIRMRIDE,
      page: () => const ConfirmrideView(),
      binding: ConfirmrideBinding(),
    ),
    GetPage(
      name: _Paths.VIEWRIDE,
      page: () => const ViewrideView(),
      binding: ViewrideBinding(),
    ),
    GetPage(
      name: _Paths.FINISHRIDE,
      page: () => const FinishrideView(),
      binding: FinishrideBinding(),
    ),
    GetPage(
      name: _Paths.EDITPROFILE,
      page: () => const EditprofileView(),
      binding: EditprofileBinding(),
    ),
    GetPage(
      name: _Paths.WALLET,
      page: () => const WalletView(),
      binding: WalletBinding(),
    ),
    GetPage(
      name: _Paths.ADDTOWALLET,
      page: () => const AddToWalletView(),
      binding: AddtowalletBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT,
      page: () => const PaymentView(),
      binding: PaymentBinding(),
    ),
    GetPage(
      name: _Paths.HTMLCONTENT,
      page: () => const HtmlcontentView(),
      binding: HtmlcontentBinding(),
    ),
    GetPage(
      name: _Paths.VEHICLEINFO,
      page: () => const VehicleinfoView(),
      binding: VehicleinfoBinding(),
    ),
    GetPage(
      name: _Paths.BID_RESPONSE,
      page: () => const BidResponseView(),
      binding: BidResponseBinding(),
    ),
    GetPage(
      name: _Paths.MYVEHICLE,
      page: () => const MyvehicleView(),
      binding: MyvehicleBinding(),
    ),
    GetPage(
      name: _Paths.ADDVEHICLE,
      page: () => const AddvehicleView(),
      binding: AddvehicleBinding(),
    ),
    GetPage(
      name: _Paths.SPLASHSCREEN,
      page: () => const SplashscreenView(),
      binding: SplashscreenBinding(),
    ),
    GetPage(
      name: _Paths.MANUAL_PAYMENT,
      page: () => const ManualPaymentView(),
      binding: ManualPaymentBinding(),
    ),
    GetPage(
      name: _Paths.ADDPROFILE,
      page: () => const AddprofileView(),
      binding: AddprofileBindings(),
    ),
  ];
}
