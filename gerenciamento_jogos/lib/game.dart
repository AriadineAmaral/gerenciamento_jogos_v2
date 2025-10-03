class Game {
  final int id;
  final String title;
  final String platform;
  final int releaseYear;
  final String imageUrl;

  Game({
    required this.id,
    required this.title,
    required this.platform,
    required this.releaseYear,
    required this.imageUrl,
  });



  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id'],
      title: json['title'],
      platform: json['platform'],
      releaseYear: json['releaseYear'],
      imageUrl: json['imageUrl'],
    );
  }
}
