class ApiRepository{
  static const String baseUrl = "http://143.244.201.159:5000";
  static const String accessToken = "dRYWYLrWJpu9d3FUby6fDMF6b4PF2VkcRrDNL3FT3byqLfT6PGD3jrAPWntf7mT5G96YwMcwTghxSMF4hy79e_";

  static const String register = "/auth/register";
  static const String login = "/auth/login";


  //method
  static Uri get registrionUrl => Uri.parse(baseUrl+register);
  static Uri get loginUrl => Uri.parse(baseUrl+login);

}