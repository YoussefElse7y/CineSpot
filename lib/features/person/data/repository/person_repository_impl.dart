import 'package:cine_spot/core/failure/failure.dart';
import 'package:cine_spot/features/person/data/datasources/person_remote_datasource.dart';
import 'package:cine_spot/features/person/data/models/person_credit_model.dart';
import 'package:cine_spot/features/person/data/models/person_details_model.dart';
import 'package:cine_spot/features/person/domain/entities/person_credit_entity.dart';
import 'package:cine_spot/features/person/domain/entities/person_details_entity.dart';
import 'package:cine_spot/features/person/domain/repository/person_repository.dart';
import 'package:dartz/dartz.dart';

class PersonRepositoryImpl implements PersonRepository {
  final PersonRemoteDataSource _personRemoteDataSource;

  PersonRepositoryImpl(this._personRemoteDataSource);

  @override
  Future<Either<Failure, PersonDetailsEntity>> getPersonDetails(
    int personId, {
    String? language,
  }) async {
    try {
      final json = await _personRemoteDataSource.getPersonDetails(
        personId,
        language: language,
      );
      return Right(PersonDetailsModel.fromJson(json));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PersonCreditEntity>>> getPersonKnownFor(
    int personId, {
    String? language,
  }) async {
    try {
      final json = await _personRemoteDataSource.getPersonCombinedCredits(
        personId,
        language: language,
      );

      final cast = (json['cast'] as List<dynamic>? ?? [])
          .map((e) => PersonCreditModel.fromJson(e as Map<String, dynamic>))
          .toList();

      // Sort by popularity so the most notable roles show up first.
      cast.sort((a, b) => b.popularity.compareTo(a.popularity));

      return Right(cast);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
