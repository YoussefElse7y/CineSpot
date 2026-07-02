import 'package:cine_spot/features/person/domain/entities/person_credit_entity.dart';
import 'package:cine_spot/features/person/domain/entities/person_details_entity.dart';
import 'package:cine_spot/features/person/domain/usecases/get_person_details_usecase.dart';
import 'package:cine_spot/features/person/domain/usecases/get_person_known_for_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'person_event.dart';
part 'person_state.dart';

class PersonBloc extends Bloc<PersonEvent, PersonState> {
  final GetPersonDetailsUseCase getPersonDetailsUseCase;
  final GetPersonKnownForUseCase getPersonKnownForUseCase;

  PersonBloc({
    required this.getPersonDetailsUseCase,
    required this.getPersonKnownForUseCase,
  }) : super(const PersonState()) {
    on<LoadPersonDetails>(_onLoadPersonDetails);
    on<LoadPersonKnownFor>(_onLoadPersonKnownFor);
    on<ResetPerson>((event, emit) => emit(const PersonState()));
  }

  Future<void> _onLoadPersonDetails(
    LoadPersonDetails event,
    Emitter<PersonState> emit,
  ) async {
    emit(state.copyWith(detailsStatus: PersonDetailsStatus.loading));

    final result = await getPersonDetailsUseCase.execute(
      event.personId,
      language: event.language,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          detailsStatus: PersonDetailsStatus.error,
          detailsError: failure.toString(),
        ),
      ),
      (details) => emit(
        state.copyWith(
          detailsStatus: PersonDetailsStatus.loaded,
          personDetails: details,
        ),
      ),
    );
  }

  Future<void> _onLoadPersonKnownFor(
    LoadPersonKnownFor event,
    Emitter<PersonState> emit,
  ) async {
    emit(state.copyWith(knownForStatus: PersonKnownForStatus.loading));

    final result = await getPersonKnownForUseCase.execute(
      event.personId,
      language: event.language,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          knownForStatus: PersonKnownForStatus.error,
          knownForError: failure.toString(),
        ),
      ),
      (credits) => emit(
        state.copyWith(
          knownForStatus: PersonKnownForStatus.loaded,
          knownFor: credits,
        ),
      ),
    );
  }
}
