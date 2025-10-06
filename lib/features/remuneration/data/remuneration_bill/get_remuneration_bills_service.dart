import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/data/remuneration_bill/get_remuneration_bills_repo.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/model/api_models/api_get_remuneration_bills_model.dart';

class GetRemunerationBillsService {
  final _getRemunerationBillsRepo = GetRemunerationBillsRepository();
  ApiGetRemunerationBillsModel res = ApiGetRemunerationBillsModel();

  Future<ApiGetRemunerationBillsModel> get() async {
    final result = await _getRemunerationBillsRepo.getListRemunerationBills();
    if (result.isRight) {
      res = result.right;
      return res;
    } else {
      Error er = result.left;
      res.content = [];
      res.comment = er.error;
      return res;
    }
  }
}
