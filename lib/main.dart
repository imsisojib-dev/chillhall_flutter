import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/providers/artist_provider.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/providers/booking_provider.dart';
import 'package:chillhall_app/providers/create_event_provider.dart';
import 'package:chillhall_app/providers/event_provider.dart';
import 'package:chillhall_app/providers/slider_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'chillhall_app.dart';
import 'di_container.dart' as di;

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();  //initializing Dependency Injection
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => di.sl<AuthProvider>()),
        ChangeNotifierProvider(create: (context) => di.sl<SliderProvider>()),
        ChangeNotifierProvider(create: (context) => di.sl<ArtistProvider>()),
        ChangeNotifierProvider(create: (context) => di.sl<EventProvider>()),
        ChangeNotifierProvider(create: (context) => di.sl<AppInfoProvider>()),
        ChangeNotifierProvider(create: (context) => di.sl<CreateEventProvider>()),
        ChangeNotifierProvider(create: (context) => di.sl<BookingProvider>()),
      ],
      child: const ChillHall(),
    ),
  );
}
