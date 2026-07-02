/// Represents a single movie/tv credit that shows up on a person's
/// "Known For" list (from TMDB's /person/{id}/combined_credits endpoint).
class PersonCreditEntity {
  final int id;
  final String mediaType; // "movie" or "tv"
  final String title; // movie title OR tv show name
  final String? posterPath;
  final String? character;
  final double popularity;
  final double voteAverage;

  const PersonCreditEntity({
    required this.id,
    required this.mediaType,
    required this.title,
    required this.posterPath,
    required this.character,
    required this.popularity,
    required this.voteAverage,
  });
}
