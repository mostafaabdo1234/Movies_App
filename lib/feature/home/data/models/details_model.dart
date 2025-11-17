class DetailsModel {
  final String? backgrImage;
  final String title;
  final int voteCount;
  final num voteAverage;
  final String overview;
  final DateTime date;
  final String? url;
  final int time;

  DetailsModel({
    required this.backgrImage,
    required this.title,
    required this.voteCount,
    required this.voteAverage,
    required this.overview,
    required this.date,
    required this.url,
    required this.time,
  });

  factory DetailsModel.fromJson(json) {
    return DetailsModel(
      backgrImage: json['backdrop_path'] ?? '',
      title: json['original_title'],
      voteCount: json['vote_count'],
      voteAverage: json['vote_average'],
      overview: json['overview'],
      date: DateTime.parse(json['release_date']),
      url: (json['videos']?['results'] != null && 
      json['videos']['results'].isNotEmpty)
    ? json['videos']['results'][0]['key']
    : '',
      time: json['runtime'],
    );
  }
}
