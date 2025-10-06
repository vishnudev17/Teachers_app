import 'package:goethe_teachers_mobile_app/features/profile/data/get_website_static_texts/get_website_static_texts_repo.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_all_website_static_texts_model.dart';

class GetWebsiteStaticTextsService {
  final _getWebsiteStaticTextRepo = GetWebsiteStaticTextsRepository();
  ApiGetAllWebsiteStaticTextsModel res = ApiGetAllWebsiteStaticTextsModel();

  Future<ApiGetAllWebsiteStaticTextsModel> get() async {
    final result = await _getWebsiteStaticTextRepo.getAllWebsiteStaticTexts();
    if (result.isRight) {
      res = result.right;
      return res;
    } else {
      res.content = [];
      return res;
    }
  }
}
