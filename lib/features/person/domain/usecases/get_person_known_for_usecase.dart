import 'package:cine_spot/core/failure/failure.dart';
import 'package:cine_spot/features/person/domain/entities/person_credit_entity.dart';
import 'package:cine_spot/features/person/domain/repository/person_repository.dart';
import 'package:dartz/dartz.dart';

class GetPersonKnownForUseCase {
  final PersonRepository personRepository;

  GetPersonKnownForUseCase(this.personRepository);

  Future<Either<Failure, List<PersonCreditEntity>>> execute(
    int personId, {
    String? language,
  }) async {
    return await personRepository.getPersonKnownFor(
      personId,
      language: language,
    );
  }
}
