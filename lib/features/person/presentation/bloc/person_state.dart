part of 'person_bloc.dart';

enum PersonDetailsStatus { initial, loading, loaded, error }

enum PersonKnownForStatus { initial, loading, loaded, error }

class PersonState extends Equatable {
  final PersonDetailsStatus detailsStatus;
  final PersonKnownForStatus knownForStatus;

  final PersonDetailsEntity? personDetails;
  final List<PersonCreditEntity>? knownFor;

  final String? detailsError;
  final String? knownForError;

  const PersonState({
    this.detailsStatus = PersonDetailsStatus.initial,
    this.knownForStatus = PersonKnownForStatus.initial,
    this.personDetails,
    this.knownFor,
    this.detailsError,
    this.knownForError,
  });

  PersonState copyWith({
    PersonDetailsStatus? detailsStatus,
    PersonKnownForStatus? knownForStatus,
    PersonDetailsEntity? personDetails,
    List<PersonCreditEntity>? knownFor,
    String? detailsError,
    String? knownForError,
  }) {
    return PersonState(
      detailsStatus: detailsStatus ?? this.detailsStatus,
      knownForStatus: knownForStatus ?? this.knownForStatus,
      personDetails: personDetails ?? this.personDetails,
      knownFor: knownFor ?? this.knownFor,
      detailsError: detailsError ?? this.detailsError,
      knownForError: knownForError ?? this.knownForError,
    );
  }

  @override
  List<Object?> get props => [
    detailsStatus,
    knownForStatus,
    personDetails,
    knownFor,
    detailsError,
    knownForError,
  ];
}
