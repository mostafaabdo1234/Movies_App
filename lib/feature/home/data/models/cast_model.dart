class CastModel {
  final String? profile;
  final String name;

  CastModel({required this.profile, required this.name});

  factory CastModel.fromJson(json) {
    return CastModel(
      profile: json['profile_path']??'',
      name: json['original_name'],
    );
  }
}
