import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart' as net;
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_faculty_by_id_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_update_faculty_model.dart';
import 'package:http_parser/http_parser.dart';

class UpdateFacultyRepository {
  final net.NetworkService _networkService = net.NetworkService();
  String url = '/UserServiceMobile/UpdateFaculty';
  Future<Either<net.Error, ApiGetFacultyByIdModel>> updateFaculty(
      PmUpdateFacultyModel model) async {
    String fileNamedt =
        model.facultyPic != null ? model.facultyPic!.path.split('/').last : "";
    FormData formData = FormData.fromMap({
      "facultyPic": model.facultyPic != null
          ? await MultipartFile.fromFile(model.facultyPic!.path,
              filename: fileNamedt, contentType: MediaType('image', '*'))
          : null,
      "facultyDetails": MultipartFile.fromString(
        jsonEncode(model.facultyDetails!.toJson()),
        contentType: MediaType.parse('application/json'),
      ),
    });

    Either<net.Error, net.Response> result =
        await _networkService.postMultipartRequest(path: url, body: formData);
    if (result.isRight) {
      return Right(ApiGetFacultyByIdModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
