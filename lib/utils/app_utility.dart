import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';

class AppUtility {
  //course type color
  static Color getCourseTypeColor(String status) {
    if (status == "Exam") {
      return AppColors.examGreen;
    } else if (status == "Course") {
      return AppColors.courseBlue;
    } else {
      return AppColors.courseBlue;
    }
  }

  //batch color
  static Color getBatchColor(String batchName) {
    if (batchName == "A1") {
      return AppColors.batchBlue;
    } else if (batchName == "A2") {
      return AppColors.batchOrange;
    } else if (batchName == "B1") {
      return AppColors.batchGreen;
    } else if (batchName == "B2") {
      return AppColors.batchYellow;
    } else if (batchName == "C1") {
      return AppColors.batchRed;
    } else if (batchName == "C2") {
      return AppColors.batchViolet;
    } else {
      return AppColors.batchOrange;
    }
  }
}
