import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/profile_model.dart';
import 'package:kashop/service_locator.dart';

abstract class ProfileApiService {
  Future<Either<Failure, UserModel>> getUserById(String userId);
  Future<Either<Failure, UserModel>> editUser(String userId, UserModel user);
}

class ProfileApiServiceImp extends ProfileApiService {
  @override
  Future<Either<Failure, UserModel>> getUserById(String userId) async {
    try {
      final response = await sl<DioClient>().get(ApiUrls.userByUserId(userId));

      return Right(
        UserModel.fromJson(response.data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return Left(_failure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> editUser(
    String userId,
    UserModel user,
  ) async {
    try {
      await sl<DioClient>().patch(
        ApiUrls.editUserByUserId(userId),
        data: user.toJson(),
      );

      return Right(user);
    } on DioException catch (e) {
      return Left(_failure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  ServerFailure _failure(DioException e) {
    final data = e.response?.data;
    final message = (data is Map && data['message'] != null)
        ? data['message'].toString()
        : (e.message ?? 'Unknown error');
    return ServerFailure(message);
  }
}