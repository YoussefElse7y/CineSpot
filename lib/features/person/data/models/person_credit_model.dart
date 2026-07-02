import '../../domain/entities/person_credit_entity.dart';

class PersonCreditModel extends PersonCreditEntity {
  const PersonCreditModel({
    required super.id,
    required super.mediaType,
    required super.title,
    required super.posterPath,
    required super.character,
    required super.popularity,
    required super.voteAverage,
  });

  factory PersonCreditModel.fromJson(Map<String, dynamic> json) {
    final mediaType = json['media_type'] ?? 'movie';
    // Movies use "title", TV shows use "name".
    final title = mediaType == 'tv'
        ? (json['name'] ?? json['original_name'] ?? '')
        : (json['title'] ?? json['original_title'] ?? '');

    return PersonCreditModel(
      id: json['id'] ?? 0,
      mediaType: mediaType,
      title: title,
      posterPath: json['poster_path'],
      character: json['character'],
      popularity: (json['popularity'] ?? 0).toDouble(),
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
    );
  }
}
