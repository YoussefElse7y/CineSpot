import 'package:cine_spot/core/network/api_constants.dart';
import 'package:dio/dio.dart';

abstract class PersonRemoteDataSource {
  /// GET /person/{person_id}
  Future<Map<String, dynamic>> getPersonDetails(
    int personId, {
    String? language,
  });

  /// GET /person/{person_id}/combined_credits
  Future<Map<String, dynamic>> getPersonCombinedCredits(
    int personId, {
    String? language,
  });
}

class PersonRemoteDataSourceImpl implements PersonRemoteDataSource {
  final Dio dio;

  PersonRemoteDataSourceImpl(this.dio);

  @override
  Future<Map<String, dynamic>> getPersonDetails(
    int personId, {
    String? language,
  }) async {
    final response = await dio.get(
      '${ApiConstants.personDetails}/$personId',
      queryParameters: {'language': language ?? 'en-US'},
    );
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getPersonCombinedCredits(
    int personId, {
    String? language,
  }) async {
    final response = await dio.get(
      '${ApiConstants.personDetails}/$personId/${ApiConstants.personCombinedCredits}',
      queryParameters: {'language': language ?? 'en-US'},
    );
    return response.data as Map<String, dynamic>;
  }
}
