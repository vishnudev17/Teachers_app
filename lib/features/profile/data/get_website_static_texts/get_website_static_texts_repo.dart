import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_all_website_static_texts_model.dart';

class GetWebsiteStaticTextsRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/UserServiceMobile/GetAllWebsiteStaticTexts';
  Future<Either<Error, ApiGetAllWebsiteStaticTextsModel>>
      getAllWebsiteStaticTexts() async {
    Either<Error, Response> result =
        await _networkService.getRequest(path: url);
    if (result.isRight) {
      return Right(
          ApiGetAllWebsiteStaticTextsModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
