import 'package:chillhall_app/screens/artist_profile/artist_profile_screen.dart';
import 'package:chillhall_app/screens/auth/login/login_screen.dart';
import 'package:chillhall_app/screens/auth/signup/signup_screen.dart';
import 'package:chillhall_app/screens/event_details/event_details_screen.dart';
import 'package:chillhall_app/screens/main/main_screen.dart';
import 'package:chillhall_app/screens/more/about/about_us_screen.dart';
import 'package:chillhall_app/screens/more/buy_ticket/how_to_buy_ticket.dart';
import 'package:chillhall_app/screens/more/contact/contact_screen.dart';
import 'package:chillhall_app/screens/more/find_ticket/find_ticket_screen.dart';
import 'package:chillhall_app/screens/more/host_show/how_to_host_show.dart';
import 'package:chillhall_app/screens/more/packages/packages_screen.dart';
import 'package:chillhall_app/screens/more/privacy-policy/privacy_policy_screen.dart';
import 'package:chillhall_app/screens/more/submit-content/submit_content_screen.dart';
import 'package:chillhall_app/screens/more/voucher_card/voucher_card_screen.dart';
import 'package:chillhall_app/screens/movie_details/movie_details_screen.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_confirmation_screen.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_info_screen.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_timelines_section.dart';
import 'package:flutter/material.dart';

class Routes {

  static const String MAIN_SCREEN = '/';
  static const String MAIN_SCREEN_EVENT = '/event';
  static const String HOME_SCREEN = '/home';
  static const String ARTIST_PROFILE = '/artist-profile';
  static const String EVENT_DETAILS_SCREEN = '/event-details-screen';
  static const String MOVIE_DETAILS_SCREEN = '/movie-details-screen';

  //more section
  static const String HOW_TO_HOST_SHOW = "/how-to-host-show";
  static const String HOW_TO_BUY_TICKET = "/how-to-buy-ticket";
  static const String FIND_YOUR_TICKET = "/find-your-ticket";
  static const String SUBMIT_YOUR_CONTENT = "/submit-your-content";
  static const String MORE_PACKAGES = "/more-packages";
  static const String MORE_VOUCHERS = "/more-vouchers";
  static const String MORE_ABOUT_US = "/more-about-us";
  static const String MORE_CONTACT = "/more-contact";
  static const String MORE_PRIVACY_POLICY = "/more-privacy-policy";

  //auth secction
  static const String SIGN_UP = "/signup";
  static const String LOGIN = "/login";

  //ticket-booking
  static const String TICKET_BOOKING_TIMELINES = "/ticket-booking";
  static const String TICKET_BOOKING_CONFIRMATION = "/ticket-confirmation";


  static String getMainRoute() => MAIN_SCREEN;
  static String getHomeRoute() => HOME_SCREEN;
  static String getArtistProfileRoute() => ARTIST_PROFILE;

  //static String getPaymentRoute(String page, String id, int user) => '$PAYMENT_SCREEN?page=$page&id=$id&user=$user';
 /* static String getMapRoute(String address, String type, String lat, String long, String name, String num, int id, int user) {
    return '$MAP_SCREEN?address=$address&type=$type&lat=$lat&long=$long&name=$name&num=$num&id=$id&user=$user';
  }
  static String getAddAddressRoute(String page, String action, String address, String type, String lat, String long, String name, String num, int id, int user) {
    return '$ADD_ADDRESS_SCREEN?page=$page&action=$action&address=$address&type=$type&lat=$lat&long=$long&name=$name&num=$num&id=$id&user=$user';
  }*/
}

class RouteFinder{
  static Widget findRoute(String route){
    switch(route){
      case Routes.EVENT_DETAILS_SCREEN: return EventDetailsScreen();
      case Routes.ARTIST_PROFILE: return const ArtistProfileScreen();
      case Routes.MOVIE_DETAILS_SCREEN: return const MovieDetailsScreen();
      case Routes.HOW_TO_HOST_SHOW: return const HostShowScreen();
      case Routes.HOW_TO_BUY_TICKET: return const BuyTicketScreen();
      case Routes.FIND_YOUR_TICKET: return const FindTicketScreen();
      case Routes.MORE_PACKAGES: return const PackageScreen();
      case Routes.MORE_VOUCHERS: return const VoucherCardScreen();
      case Routes.MORE_ABOUT_US: return const AboutUsScreen();
      case Routes.MORE_CONTACT: return const ContactScreen();
      case Routes.SUBMIT_YOUR_CONTENT: return const SubmitContentScreen();
      case Routes.MORE_PRIVACY_POLICY: return const PrivacyPolicyScreen();
      case Routes.LOGIN: return LoginScreen();
      case Routes.SIGN_UP: return SignUpScreen();
      case Routes.TICKET_BOOKING_TIMELINES: return const TicketBookingInfoScreen();
      case Routes.TICKET_BOOKING_CONFIRMATION: return const TicketBookingConfirmationSection();
      default: return MainScreen();
    }
  }
}