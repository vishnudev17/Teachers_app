import 'dart:convert';

import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/get_user_activities/get_user_activities_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_user_activities_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_user_activities_model.dart';

class GetUserActivitiesService {
  final _getUserActivitiesRepo = GetUserActivitiesRepository();
  ApiGetUserActivitiesModel res = ApiGetUserActivitiesModel();

  Future<ApiGetUserActivitiesModel> get(PmGetUserActivitiesModel model) async {
    print(model.startDate);
    print(model.endDate);
    final result =
        await _getUserActivitiesRepo.getUserActivitiesAgainstDateRange(model);
    if (result.isRight) {
      res = result.right;
      print(jsonEncode(res.content));

      return res;
    } else {
      Error er = result.left;
      res.comment = er.error;
      return res;
    }
  }
}
