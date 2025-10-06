import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/vertical_space.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/ui/acknowledgement_extra_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/presentation/notification/notification_controller.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';
import 'package:goethe_teachers_mobile_app/utils/strings.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../model/models/notification.dart';

class NotificationView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<NotificationController>(
      create: (context) => NotificationController(),
      child: Consumer<NotificationController>(builder: (context, value, child) {
        return Scaffold(
            body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                NotificationAppbar(),
                const LargeVerticalSpace(),
                NotificationList()
              ],
            ),
          ),
        ));
      }),
    );
  }
}

class TodaysDate extends StatelessWidget {
  final dateFormatter = DateFormat('d EEEE y');
  @override
  Widget build(BuildContext context) {
    return Text(
      dateFormatter.format(DateTime.now()),
      style: const TextStyle(fontSize: 12),
    );
  }
}

class NotificationAppbar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TodaysDate(),
              const ExtraSmallVerticalSpace(),
              Text(
                AppStrings.todaysnotification,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(fontWeight: FontWeight.bold),
              )
            ],
          ),
          Consumer<ProfileController>(builder: (context, value, child) {
            return InkWell(
              onTap: () => context.goNamed(AppRoute.profile.name),
              child: CircleAvatar(
                radius: 30,
                foregroundImage: NetworkImage(value.faculty.profileImageUrl!),
                backgroundImage: AssetImage(Utils.getAssetPng('img_profile')),
              ),
            );
          })
        ],
      ),
    );
  }
}

class NotificationList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var _controller = Provider.of<NotificationController>(context);
    return ChangeNotifierProvider.value(
        value: _controller,
        child: Expanded(
            child: _controller.getLoading
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : _controller.notificationList.isEmpty
                    ? NotificationEmpty()
                    : ListView.separated(
                        separatorBuilder: (context, index) => Divider(),
                        itemCount: _controller.notificationList.length,
                        itemBuilder: (context, index) {
                          final notification =
                              _controller.notificationList[index];
                          /* if (notification is AcknowledgeNotification) {
                            return NotificationAcknowledgeTile(
                                notification, _controller);
                          }  else*/
                          if (notification is NotificationModel) {
                            if (notification.needConfirmation!) {
                              return NotificationAcknowledgeTile(
                                  notification, _controller);
                            } else {
                              return NotificationCard(notification);
                            }
                          } else {
                            return OlderNotificationText();
                          }
                        })));
  }
}

// ignore: must_be_immutable
class NotificationAcknowledgeTile extends StatelessWidget {
  final NotificationController controller;
  final NotificationModel /* AcknowledgeNotification */ notification;
  NotificationAcknowledgeTile(this.notification, this.controller);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20), color: containerGrey),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notification.body,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const MediumVerticalSpace(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                notification.getTimeAgo() /* timeInterval */,
                style: TextStyle(color: textGreyColor),
              ),
              TextButton(
                  onPressed: () {
                    context.goNamed(AppRoute.acknowledgement.name,
                        extra: AcknowledgementExtraModel(
                          notification: notification,
                          notificationController: controller,
                        ));
                  },
                  child: const Text(
                    AppStrings.viewMore,
                    style: TextStyle(color: Colors.white),
                  ))
            ],
          )
        ],
      ),
    );
  }
}

class OlderNotificationText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Text(
        AppStrings.olderNotification,
        style: Theme.of(context)
            .textTheme
            .titleMedium!
            .copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ignore: must_be_immutable
class NotificationCard extends StatelessWidget {
  NotificationModel notificationModel;

  NotificationCard(this.notificationModel);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notificationModel.body,
            style: Theme.of(context)
                .textTheme
                .bodyLarge!
                .copyWith(fontWeight: FontWeight.w500),
          ),
          const SmallVerticalSpace(),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                notificationModel.getTimeAgo(),
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(color: textGreyColor),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class NotificationEmpty extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          SvgPicture.asset(
            Utils.getAssetSvg('notification_empty'),
            height: 200,
            width: 200,
          ),
          const MediumVerticalSpace(),
          const Text(
            AppStrings.nonotification,
            style: TextStyle(color: AppColors.lightGrey),
          )
        ],
      ),
    );
  }
}
