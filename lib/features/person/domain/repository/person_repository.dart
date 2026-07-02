import 'package:cine_spot/core/failure/failure.dart';
import 'package:cine_spot/features/person/domain/entities/person_credit_entity.dart';
import 'package:cine_spot/features/person/domain/entities/person_details_entity.dart';
import 'package:dartz/dartz.dart';

abstract class PersonRepository {
  Future<Either<Failure, PersonDetailsEntity>> getPersonDetails(
    int personId, {
    String? language,
  });

  Future<Either<Failure, List<PersonCreditEntity>>> getPersonKnownFor(
    int personId, {
    String? language,
  });
}
