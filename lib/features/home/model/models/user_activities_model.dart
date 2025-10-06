import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';

class UserActivitiesModel {
  List<TimeTableModel>? batchTimeTableDetails;
  //List<BatchesModel>? batches;
  List<AdditionalTaskModel>? additionalTasks;

  UserActivitiesModel({
    this.batchTimeTableDetails,
    //this.batches,
    this.additionalTasks,
  });

  factory UserActivitiesModel.fromJson(Map<String, dynamic> json) =>
      UserActivitiesModel(
        batchTimeTableDetails:
            TimeTableModel.parseItems(json["batchTimeTableDetails"]),
        //batches: BatchesModel.parseItems(json["batches"]),
        additionalTasks:
            AdditionalTaskModel.parseItems(json["additionalTasks"]),
      );

  Map<String, dynamic> toJson() => {
        "batchTimeTableDetails": batchTimeTableDetails,
        //"batches": batches,
        "additionalTasks": additionalTasks,
      };

  static List<UserActivitiesModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<UserActivitiesModel> pros =
          list.map((data) => UserActivitiesModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  UserActivitiesModel copyItem() => UserActivitiesModel(
        batchTimeTableDetails: batchTimeTableDetails,
        // batches: batches,
        additionalTasks: additionalTasks,
      );

  List<UserActivitiesModel> copyItems(List<UserActivitiesModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
