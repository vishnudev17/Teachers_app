import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_session_model.dart';

class PmSessionSplitModel {
  String? batchTimeTableId;
  PmSessionModel session;

  PmSessionSplitModel({
    this.batchTimeTableId,
    required this.session,
  });

  factory PmSessionSplitModel.fromJson(Map<String, dynamic> json) =>
      PmSessionSplitModel(
        batchTimeTableId:
            ConvertService.convertString(json["batchTimeTableId"]),
        session: PmSessionModel.fromJson(json['session']),
      );

  Map<String, dynamic> toJson() => {
        "batchTimeTableId": batchTimeTableId,
        "session": session,
      };

  static List<PmSessionSplitModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmSessionSplitModel> pros =
          list.map((data) => PmSessionSplitModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmSessionSplitModel copyItem() => PmSessionSplitModel(
        batchTimeTableId: batchTimeTableId,
        session: session,
      );

  List<PmSessionSplitModel> copyItems(List<PmSessionSplitModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
