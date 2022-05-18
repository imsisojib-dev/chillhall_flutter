class ApiRepository{
  static const String baseUrl = "http://143.244.201.159:5000";
  static const String imageBaseUrl = "http://143.244.201.159:5000/";
  static const String accessToken = "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_";

  static const String register = "/auth/register";
  static const String login = "/auth/login";
  static const String update_profile = "/auth/update-profile";

  //artist
  static const String artist_list = "/ticket/home/all-artists";
  static const String top_10_artist_list = "/ticket/home/top-10-artists";
  static const String artist_you_may_like = "/ticket/home/artist-you-may-like";

  //tickets
  static const String home_sliders = "/ticket/home/sliders";
  static const String ticket_lists = "/payment/ticket-list";
  static const String find_ticket_token = "/payment/find-ticket";

  //events
  static const String upcoming_events = "/ticket/home/upcoming-events";
  static const String all_events = "/ticket/home/all-events";
  static const String create_event = "/ticket/home/create-event-app";

  //get-info
  static const String getInfo = "/ticket/home/getinfo";

  //buy ticket
  static const String buy_ticket = "/payment/buy-ticket";

  //method
  static Uri convertToUri(String endPoint){
    return Uri.parse(baseUrl+endPoint);
  }

}