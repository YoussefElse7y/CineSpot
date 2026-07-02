import '../../domain/entities/person_details_entity.dart';

class PersonDetailsModel extends PersonDetailsEntity {
  const PersonDetailsModel({
    required super.id,
    required super.name,
    required super.adult,
    required super.alsoKnownAs,
    required super.biography,
    required super.birthday,
    required super.deathday,
    required super.gender,
    required super.homepage,
    required super.imdbId,
    required super.knownForDepartment,
    required super.placeOfBirth,
    required super.popularity,
    required super.profilePath,
  });

  factory PersonDetailsModel.fromJson(Map<String, dynamic> json) {
    return PersonDetailsModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      adult: json['adult'] ?? false,
      alsoKnownAs:
          (json['also_known_as'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      biography: (json['biography'] as String?)?.trim().isEmpty ?? true
          ? null
          : json['biography'] as String,
      birthday: json['birthday'],
      deathday: json['deathday'],
      gender: json['gender'] ?? 0,
      homepage: json['homepage'],
      imdbId: json['imdb_id'],
      knownForDepartment: json['known_for_department'] ?? '',
      placeOfBirth: json['place_of_birth'],
      popularity: (json['popularity'] ?? 0).toDouble(),
      profilePath: json['profile_path'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'adult': adult,
      'also_known_as': alsoKnownAs,
      'biography': biography,
      'birthday': birthday,
      'deathday': deathday,
      'gender': gender,
      'homepage': homepage,
      'imdb_id': imdbId,
      'known_for_department': knownForDepartment,
      'place_of_birth': placeOfBirth,
      'popularity': popularity,
      'profile_path': profilePath,
    };
  }
}
