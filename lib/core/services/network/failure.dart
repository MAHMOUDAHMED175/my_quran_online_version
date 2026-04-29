import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  ServerFailure(super.message);

  factory ServerFailure.fromDiorError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('error_connection_timeout');
      case DioExceptionType.sendTimeout:
        return ServerFailure('error_send_timeout');
      case DioExceptionType.receiveTimeout:
        return ServerFailure('error_receive_timeout');
      case DioExceptionType.badCertificate:
        return ServerFailure('error_bad_certificate');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          e.response!.statusCode!,
          e.response!.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure('error_cancel');
      case DioExceptionType.connectionError:
        return ServerFailure('error_no_internet');
      case DioExceptionType.unknown:
        return ServerFailure('error_unknown');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 404) {
      return ServerFailure('error_not_found');
    } else if (statusCode == 500) {
      return ServerFailure('error_server');
    } else if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(response['error']?['message'] ?? 'try_again');
    } else {
      return ServerFailure('error_general_api');
    }
  }
}

class LocalDatabaseFailure extends Failure {
  const LocalDatabaseFailure(super.message);
}


/*
  Future<Either<Failure, AccountModel>> getAccountsTree() async {
    emit(GetAccountsTreeLoadingState());
    try {
      final response =
          await DioHelper.getData(url: ApiEndPoints.accountsEndPoint);
      accountModel = AccountModel.fromJson(response.data);
      print(accountModel!.id);
      emit((GetAccountsTreeSuccessState()));
      return right(accountModel!);
    } catch (error) {
      print(error.toString());
      emit((GetAccountsTreeErrorState(error.toString())));
      if (error is DioException) {
        return left(ServerFailure.fromDiorError(error));
      } else {
        return left(ServerFailure(error.toString()));
      }
    }
  }
*/
