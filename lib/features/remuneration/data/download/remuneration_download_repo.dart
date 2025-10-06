import 'package:goethe_teachers_mobile_app/utils/constants.dart';

import 'download_file_service.dart';

class RemunerationDownloadRepo {
  DownloadFileService _downloadFileService = DownloadFileService();
  String _path = baseUrl + "/CourseServiceMobile/GetBillAsPdf";

  Future<void> downloadRemunerationPDF(String id) async{
   await _downloadFileService
        .downloadPaySlip(url: _path, fileExtension: 'pdf', body: {"id": id});
  }
}
