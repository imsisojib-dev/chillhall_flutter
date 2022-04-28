import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/screens/artist_profile/artist_profile_screen.dart';
import 'package:chillhall_app/screens/auth/login/login_screen.dart';
import 'package:chillhall_app/screens/event_details/event_details_screen.dart';
import 'package:chillhall_app/screens/home/home_screen.dart';
import 'package:chillhall_app/screens/main/main_screen.dart';
import 'package:chillhall_app/screens/movie_details/movie_details_screen.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';


class RouterHelper {
  static final FluroRouter router = FluroRouter();

//*******Handlers*********
  static final Handler _mainScreenHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) => MainScreen());
  static final Handler _mainEventScreenHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) => MainScreen(initialIndex: 1,));

  static final Handler _homeHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) => const HomeScreen());
  static final Handler _artistProfileHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) => const ArtistProfileScreen());
  static final Handler _eventDetailsScreen = Handler(handlerFunc: (context, Map<String, dynamic> params) =>  EventDetailsScreen());
  static final Handler _movieDetailsScreenHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) =>  const MovieDetailsScreen());
  static final Handler _loginHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) =>  LoginScreen());

  /*static Handler _languageHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) {
    return ChooseLanguageScreen(fromMenu: params['page'][0] == 'menu');
  });*/



  /*static Handler _checkoutHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) {
    CheckoutScreen _checkoutScreen = ModalRoute.of(context).settings.arguments as CheckoutScreen;
    bool _fromCart = params['page'][0] == 'cart';
    return _checkoutScreen != null ? _checkoutScreen : !_fromCart ? NotFound() : CheckoutScreen(
      amount: double.parse(params['amount'][0]), orderType: params['type'][0], cartList: null, fromCart: params['page'][0] == 'cart',
    );
  });*/



  /*static Handler _newAddressHandler = Handler(handlerFunc: (context, Map<String, dynamic> params) {
    bool _isUpdate = params['action'][0] == 'update';
    AddressModel _addressModel;
    if(_isUpdate) {
      _addressModel = AddressModel(
        id: int.parse(params['id'][0]), userId: int.parse(params['user'][0]), contactPersonName: params['name'][0], contactPersonNumber: params['num'][0],
        latitude: params['lat'][0], longitude: params['long'][0], addressType: params['type'][0], address: params['address'][0],
      );
    }
    return AddNewAddressScreen(fromCheckout: params['page'][0] == 'checkout', isEnableUpdate: _isUpdate, address: _isUpdate ? _addressModel : null);
  });*/


//*******Route Define*********
  static void setupRouter() {
    //router.notFoundHandler = _notFoundHandler;
    router.notFoundHandler = Handler(
        handlerFunc: (BuildContext? context, Map<String, List<String>> params) {
          if (kDebugMode) {
            print("ROUTE WAS NOT FOUND !!!");
          }
          return;
        });
    router.define(Routes.MAIN_SCREEN, handler: _mainScreenHandler, transitionType: TransitionType.cupertino);
    router.define(Routes.MAIN_SCREEN_EVENT, handler: _mainEventScreenHandler, transitionType: TransitionType.cupertino);


    router.define(Routes.HOME_SCREEN, handler: _homeHandler, transitionType: TransitionType.cupertino);
    router.define(Routes.ARTIST_PROFILE, handler: _artistProfileHandler, transitionType: TransitionType.cupertino);
    router.define(Routes.EVENT_DETAILS_SCREEN, handler: _eventDetailsScreen, transitionType: TransitionType.cupertino);
    router.define(Routes.MOVIE_DETAILS_SCREEN, handler: _eventDetailsScreen, transitionType: TransitionType.cupertino);
    router.define(Routes.LOGIN, handler: _loginHandler,transitionType: TransitionType.cupertino);
  }
}