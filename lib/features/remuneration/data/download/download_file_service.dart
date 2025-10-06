import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:open_file/open_file.dart';

class DownloadFileService {
  NetworkService _networkService = NetworkService();

  downloadPaySlip(
      {required String url,
      required String fileExtension,
      Map<String, dynamic>? body}) async {
    Dio dio = Dio();
    /* final output = Platform.isAndroid
        ? await getExternalStorageDirectory() //FOR ANDROID
        : await getApplicationSupportDirectory(); */
    String fileName = DateTime.now().microsecondsSinceEpoch.toString();
    String currentExtension = fileExtension;
    String directoryPath = await _getDownloadDir();
    // String savedPath = "${output?.path}/$fileName.$currentExtension";
    String savedPath = "$directoryPath$fileName.$currentExtension";
    await downloadFile(dio, url, savedPath, body: body);
  }

  Future downloadFile(Dio dio, String url, String savePath,
      {Map<String, dynamic>? body}) async {
    try {
      Options options = await _networkService.setToken();
      options.method = 'POST';
      await dio.download(url, savePath, data: body, options: options);

      await OpenFile.open(savePath);
    } catch (_) {
      Fluttertoast.showToast(
          msg: "Failed to Download",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
    }
  }

  Future<String> _getDownloadDir() async {
    /* final Directory appDocDir = await getApplicationDocumentsDirectory();
    const foldername = "download"; */
    final Directory appDirectory = Directory("/storage/emulated/0/Download/");
    if (await appDirectory.exists()) {
      //print("exist");
      return appDirectory.path;
    } else {
      final newDir = await appDirectory.create(recursive: true);
      return newDir.path;
    }
  }
}
