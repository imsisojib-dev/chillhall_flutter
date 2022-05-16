import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/providers/artist_provider.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/providers/booking_provider.dart';
import 'package:chillhall_app/providers/create_event_provider.dart';
import 'package:chillhall_app/providers/event_provider.dart';
import 'package:chillhall_app/providers/slider_provider.dart';
import 'package:chillhall_app/repositories/appinfo_repository.dart';
import 'package:chillhall_app/repositories/artist_repository.dart';
import 'package:chillhall_app/repositories/auth_repository.dart';
import 'package:chillhall_app/repositories/booking_repository.dart';
import 'package:chillhall_app/repositories/event_repository.dart';
import 'package:chillhall_app/repositories/slider_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  //repositories
  sl.registerFactory(() => AuthRepository());
  sl.registerFactory(() => SliderRepository());
  sl.registerFactory(() => ArtistRepository());
  sl.registerFactory(() => EventRepository());
  sl.registerFactory(() => AppInfoRepository());
  sl.registerFactory(() => BookingRepository());

  // Providers
  sl.registerFactory(() => AuthProvider(authRepository: sl(),sharedPreferences: sl()));
  sl.registerFactory(() => SliderProvider(sliderRepository: sl(),));
  sl.registerFactory(() => ArtistProvider(artistRepository: sl(),));
  sl.registerFactory(() => EventProvider(eventRepository: sl(),));
  sl.registerFactory(() => AppInfoProvider(appInfoRepository: sl(),));
  sl.registerFactory(() => CreateEventProvider(eventRepository: sl()));
  sl.registerFactory(() => BookingProvider());

}