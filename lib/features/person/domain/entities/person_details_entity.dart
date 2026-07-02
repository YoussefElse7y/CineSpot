class PersonDetailsEntity {
  final int id;
  final String name;
  final bool adult;
  final List<String> alsoKnownAs;
  final String? biography;
  final String? birthday;
  final String? deathday;
  final int gender;
  final String? homepage;
  final String? imdbId;
  final String knownForDepartment;
  final String? placeOfBirth;
  final double popularity;
  final String? profilePath;

  const PersonDetailsEntity({
    required this.id,
    required this.name,
    required this.adult,
    required this.alsoKnownAs,
    required this.biography,
    required this.birthday,
    required this.deathday,
    required this.gender,
    required this.homepage,
    required this.imdbId,
    required this.knownForDepartment,
    required this.placeOfBirth,
    required this.popularity,
    required this.profilePath,
  });
}
