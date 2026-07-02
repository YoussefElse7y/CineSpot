part of 'person_bloc.dart';

abstract class PersonEvent extends Equatable {
  const PersonEvent();

  @override
  List<Object?> get props => [];
}

class LoadPersonDetails extends PersonEvent {
  final int personId;
  final String? language;

  const LoadPersonDetails(this.personId, {this.language});

  @override
  List<Object?> get props => [personId, language];
}

class LoadPersonKnownFor extends PersonEvent {
  final int personId;
  final String? language;

  const LoadPersonKnownFor(this.personId, {this.language});

  @override
  List<Object?> get props => [personId, language];
}

class ResetPerson extends PersonEvent {
  const ResetPerson();
}
