import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/home_controller.dart';

class AddNewTaskExtraModel {
  HomeController? homeController;
  AdditionalTaskModel? additionalTask;

  AddNewTaskExtraModel({
    this.homeController,
    this.additionalTask,
  });
}
