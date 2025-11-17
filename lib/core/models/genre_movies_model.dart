class GenreMoviesModel {
  final int id;
  final String? backgrImage;
  final String title;
  final int voteCount;
  final num voteAverage;

  GenreMoviesModel({
    required this.id,
    required this.backgrImage,
    required this.title,
    required this.voteCount,
    required this.voteAverage,
  });
  factory GenreMoviesModel.fromJson(json) {
    return GenreMoviesModel(
      id: json['id'],
      backgrImage: json['backdrop_path'] ?? '',
      title:
          json['title'] ??
          json['original_title'] ??
          json['name'] ??
          json['original_name'] ??
          'No Title',
      voteCount: json['vote_count'] ?? 0,
      voteAverage: json['vote_average'] ?? 0,
    );
  }
}
