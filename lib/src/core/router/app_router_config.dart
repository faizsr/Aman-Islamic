import 'package:aman_mobile/src/core/navigation/views/bottom_nav_page.dart';
import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/sign_in_page.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/sign_up_page.dart';
import 'package:aman_mobile/src/features/auth/presentation/views/verify_otp_page.dart';
import 'package:aman_mobile/src/features/calendar/presentation/views/calendar_page.dart';
import 'package:aman_mobile/src/features/calendar/presentation/bindings/fasting_bindings.dart';
import 'package:aman_mobile/src/features/calendar/presentation/views/fasting_page.dart';
import 'package:aman_mobile/src/features/hadith/presentation/bindings/hadith_bindings.dart';
import 'package:aman_mobile/src/features/hadith/presentation/views/hadith_book_list_page.dart';
import 'package:aman_mobile/src/features/hadith/presentation/views/hadith_chapter_list_page.dart';
import 'package:aman_mobile/src/features/hadith/presentation/views/hadiths_list_page.dart';
import 'package:aman_mobile/src/features/home/presentation/bindings/location_bindings.dart';
import 'package:aman_mobile/src/features/home/presentation/views/all_feature_list_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/menstrual_guide_detail_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/menstrual_guide_list_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/moulid_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/ai_chat_bot_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/privacy_policy_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/terms_and_conditions_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/theme_switch_page.dart';
import 'package:aman_mobile/src/features/qibla_finder/presentation/bindings/qibla_bindings.dart';
import 'package:aman_mobile/src/features/home/presentation/bindings/tasbih_bindings.dart';
import 'package:aman_mobile/src/features/home/presentation/views/change_location_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/donation_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/dua_list_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/dua_view_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/names_of_allah_list_page.dart';
import 'package:aman_mobile/src/features/qibla_finder/presentation/views/qibla_page.dart';
import 'package:aman_mobile/src/features/home/presentation/views/tasbih_counter_page.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/bindings/masjid_locator_bindings.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/views/mosque_list_page.dart';
import 'package:aman_mobile/src/features/prayer/presentation/views/introduction_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/daily_checklist_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/edit_profile_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/reward_history_page.dart';
import 'package:aman_mobile/src/features/profile/presentation/views/settings_page.dart';
import 'package:aman_mobile/src/features/quran/presentation/views/quran_fontsize_editor_page.dart';
import 'package:aman_mobile/src/features/quran/presentation/views/quran_layout_editor_page.dart';
import 'package:aman_mobile/src/features/quran/presentation/views/quran_search_page.dart';
import 'package:aman_mobile/src/features/quran/presentation/views/quran_settings_page.dart';
import 'package:aman_mobile/src/features/quran/presentation/views/quran_surah_page.dart';
import 'package:aman_mobile/src/features/splash/presentation/view/splash_page.dart';
import 'package:aman_mobile/src/features/store/presentation/bindings/cart_bindings.dart';
import 'package:aman_mobile/src/features/store/presentation/bindings/order_bindings.dart';
import 'package:aman_mobile/src/features/store/presentation/bindings/product_bindings.dart';
import 'package:aman_mobile/src/features/store/presentation/view/cart_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/order_checkout_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/order_detail_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/order_list_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/order_success_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/product_detail_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/product_filter_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/product_search_list_page.dart';
import 'package:aman_mobile/src/features/store/presentation/view/store_products_list_page.dart';
import 'package:aman_mobile/src/features/home/presentation/bindings/zakat_bindings.dart';
import 'package:aman_mobile/src/features/home/presentation/views/zakat_calculator_page.dart';
import 'package:get/get.dart';

class AppRouterConfig {
  static final routes = [
    GetPage(
      name: AppRouterConstants.splash,
      page: () => SplashPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.main,
      page: () => BottomNavPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.quranSurah,
      page: () => const QuranSurahPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.quranSettings,
      page: () => const QuranSettingsPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.quranLayoutEditor,
      page: () => const QuranLayoutEditorPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.quranFontsizeEditor,
      page: () => const QuranFontsizeEditorPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.quranSearch,
      page: () => const QuranSearchPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.featureList,
      page: () => const AllFeatureListPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.store,
      page: () => const StoreProductsListPage(),
      transition: Transition.fade,
      binding: ProductBindings(),
    ),
    GetPage(
      name: AppRouterConstants.product,
      page: () => const ProductDetailPage(),
      transition: Transition.fade,
      binding: CartBindings(),
    ),
    GetPage(
      name: AppRouterConstants.productSearch,
      page: () => const ProductSearchListPage(),
      transition: Transition.fade,
      binding: CartBindings(),
    ),
    GetPage(
      name: AppRouterConstants.productFilter,
      page: () => const ProductFilterPage(),
      transition: Transition.fade,
      binding: CartBindings(),
    ),
    GetPage(
      name: AppRouterConstants.qibla,
      page: () => const QiblaPage(),
      transition: Transition.fade,
      binding: QiblaBindings(),
    ),
    GetPage(
      name: AppRouterConstants.tasbih,
      page: () => const TasbihCounterPage(),
      transition: Transition.fade,
      binding: TasbihBindings(),
    ),
    GetPage(
      name: AppRouterConstants.calendar,
      page: () => const CalendarPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.hadithBooks,
      page: () => const HadithBookListPage(),
      transition: Transition.fade,
      binding: HadithBindings(),
    ),
    GetPage(
      name: AppRouterConstants.hadithChapters,
      page: () => const HadithChapterListPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.hadiths,
      page: () => const HadithsListPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.duas,
      page: () => const DuaListPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.duaView,
      page: () => const DuaViewPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.names,
      page: () => const NamesOfAllahListPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.donation,
      page: () => const DonationPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.signInEmail,
      page: () => const SignInPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.signInPhone,
      page: () => const SignInPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.signUp,
      page: () => const SignUpPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.verifyOtp,
      page: () => VerifyOtpPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.masjidLocator,
      page: () => const MosquesListPage(),
      transition: Transition.fade,
      binding: MasjidLocatorBindings(),
    ),
    GetPage(
      name: AppRouterConstants.fasting,
      page: () => const FastingPage(),
      transition: Transition.fade,
      binding: FastingBindings(),
    ),
    GetPage(
      name: AppRouterConstants.zakatCalculator,
      page: () => const ZakatCalculatorPage(),
      transition: Transition.fade,
      binding: ZakatBindings(),
    ),
    GetPage(
      name: AppRouterConstants.cart,
      page: () => const CartPage(),
      transition: Transition.fade,
      binding: CartBindings(),
    ),
    GetPage(
      name: AppRouterConstants.checkout,
      page: () => const CheckoutPage(),
      transition: Transition.fade,
      binding: OrderBindings(),
    ),
    GetPage(
      name: AppRouterConstants.orders,
      page: () => const OrderListPage(),
      transition: Transition.fade,
      binding: OrderBindings(),
    ),
    GetPage(
      name: AppRouterConstants.orderSuccess,
      page: () => const OrderSuccessFailurePage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.orderDetail,
      page: () => OrderDetailPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.editProfile,
      page: () => EditProfilePage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.dailyChecklist,
      page: () => DailyChecklistPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.rewardHistory,
      page: () => RewardHistoryPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.introduction,
      page: () => IntroductionPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.settings,
      page: () => SettingsPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.theme,
      page: () => ThemeSwitchPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.privacyPolicy,
      page: () => PrivacyPolicyPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.termsAndConditions,
      page: () => TermsAndConditionsPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.changeLocation,
      page: () => ChangeLocationPage(),
      binding: LocationBindings(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.moulid,
      page: () => MoulidPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.menstrualGuide,
      page: () => MenstrualGuidePage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.menstrualGuideDetail,
      page: () => MenstrualGuideDetailPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRouterConstants.aiChatBot,
      page: () => AiChatBotPage(),
      transition: Transition.rightToLeft,
    ),
  ];
}
