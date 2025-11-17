class PopularModel {
  final int id;
  final String posterImage;
  final String originalTitle;

  PopularModel({required this.id,required this.posterImage, required this.originalTitle});

  factory PopularModel.fromJson(json) {
    return PopularModel(
      id: json['id'],
      posterImage: json['poster_path'],
      originalTitle: json['original_title'],
    );
  }
}
