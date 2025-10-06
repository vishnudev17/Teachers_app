import 'package:goethe_teachers_mobile_app/features/profile/data/get_contact_details/get_contact_details_repo.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_contact_details_model.dart';

class GetContactDetailsService {
  final _getContactDetailsRepo = GetContactDetailsRepository();
  ApiGetContactDetailsModel res = ApiGetContactDetailsModel();

  Future<ApiGetContactDetailsModel> get() async {
    final result = await _getContactDetailsRepo.getContactDetails();
    if (result.isRight) {
      res = result.right;
      return res;
    } else {
      return res;
    }
  }
}
