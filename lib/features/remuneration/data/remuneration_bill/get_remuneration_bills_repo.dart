import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/model/api_models/api_get_remuneration_bills_model.dart';

class GetRemunerationBillsRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/CourseServiceMobile/ListRemunerationBills';
  Future<Either<Error, ApiGetRemunerationBillsModel>>
      getListRemunerationBills() async {
    Either<Error, Response> result =
        await _networkService.getRequest(path: url);
    if (result.isRight) {
      return Right(ApiGetRemunerationBillsModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
