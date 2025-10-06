import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_contact_details_model.dart';

class GetContactDetailsRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/UserServicemobile/GetContactDetails';
  Future<Either<Error, ApiGetContactDetailsModel>> getContactDetails() async {
    Either<Error, Response> result =
        await _networkService.getRequest(path: url);
    if (result.isRight) {
      return Right(ApiGetContactDetailsModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
