abstract class BaseNotification {}

class NotificationModel extends BaseNotification {
  String id;
  String? title;
  String body;
  int notificationType;
  DateTime createdOn;
  String? referenceId;
  bool? isRead;
  bool? needConfirmation;

  NotificationModel({
    required this.id,
    this.title,
    required this.body,
    required this.createdOn,
    required this.notificationType,
    this.referenceId,
    this.isRead,
    this.needConfirmation,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
        id: json['id'],
        title: json['notificationTitle'],
        body: json['notificationBody'] ?? '',
        createdOn: json['createdDate'] == null
            ? DateTime.now()
            : DateTime.parse(json['createdDate']),
        notificationType: json['notificationType'],
        referenceId: json['referenceId'],
        isRead: json['isRead'],
        needConfirmation: json['needConfirmation']);
  }
}

extension NotificationModelTimeAgo on NotificationModel {
  String getTimeAgo() {
    var today = DateTime.now();
    var timeAgo = today.difference(createdOn);

    if (timeAgo.inDays > 0) {
      return '${timeAgo.inDays} days ago';
    } else if (timeAgo.inHours > 0) {
      return '${timeAgo.inHours} hours ago';
    } else {
      return 'few minutes ago';
    }
  }
}

class OlderNotificationText extends BaseNotification {}

class AcknowledgeNotification extends BaseNotification {
  String body =
      'Daniel Vincent: Rescheduled German Language A1 class to you from';
  String timeInterval = '03:10 PM To 4:00 PM';
}
