import 'package:cine_spot/core/failure/failure.dart';
import 'package:cine_spot/features/person/domain/entities/person_details_entity.dart';
import 'package:cine_spot/features/person/domain/repository/person_repository.dart';
import 'package:dartz/dartz.dart';

class GetPersonDetailsUseCase {
  final PersonRepository personRepository;

  GetPersonDetailsUseCase(this.personRepository);

  Future<Either<Failure, PersonDetailsEntity>> execute(
    int personId, {
    String? language,
  }) async {
    return await personRepository.getPersonDetails(
      personId,
      language: language,
    );
  }
}
