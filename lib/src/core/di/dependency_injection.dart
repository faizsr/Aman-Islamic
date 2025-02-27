import 'package:aman_mobile/src/features/auth/presentation/auth_injections.dart';
import 'package:aman_mobile/src/features/hadith/hadith_injections.dart';
import 'package:aman_mobile/src/features/home/presentation/home_injections.dart';
import 'package:aman_mobile/src/features/masjid_locator/presentation/masjid_locator_injections.dart';
import 'package:aman_mobile/src/features/profile/presentation/user_injections.dart';
import 'package:aman_mobile/src/features/quran/presentation/quran_injections.dart';
import 'package:aman_mobile/src/features/store/presentation/store_injections.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initInjections() async {
  await initAuthInjections();
  await initHomeInjections();
  await initUserInjections();
  await initQuranInjections();
  await initHadithInjections();
  await initMasjidLocatorInjections();
  await initStoreInjections();
}
