class ApiConfig {
  static const String baseUrl =
      "https://videogames-api-bbf46be3e1a8.herokuapp.com";
  static String games() => "$baseUrl/games";
  static String gamesById(int id) => "$baseUrl/games/$id";
  static String banners() => "$baseUrl/banners";
}
