import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/presentation/remuneration/custom_expansion_tile.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/presentation/remuneration/remuneration_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class RemunerationView extends StatefulWidget {
  const RemunerationView({super.key});

  @override
  State<RemunerationView> createState() => _RemunerationViewState();
}

class _RemunerationViewState extends State<RemunerationView> {
  RemunerationController? controller;

  final _scrollController = ScrollController();

  _lazyLoad() async {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!controller!.isLoading) {
          controller?.loadMoreData();
        }
      }
    });
  }

  @override
  void initState() {
    _lazyLoad();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<RemunerationController>(
      create: (context) => RemunerationController(),
      child: Consumer<RemunerationController>(builder: (context, value, child) {
        controller = value;
        return Scaffold(
            backgroundColor: AppColors.white,
            body: SafeArea(
                child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  _titleCard(),
                  verticalSpace(14),
                  _remunerationListView(value)
                ],
              ),
            )));
      }),
    );
  }

  Widget _titleCard() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.only(top: 16, bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getFormatedDate(DateTime.now()),
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.lightGrey,
                    fontSize: 9),
              ),
              verticalSpace(3),
              Text(
                "Remuneration Sheet",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.titleBlack,
                    fontSize: 18),
              ),
            ],
          ),
          Consumer<ProfileController>(builder: (context, value, child) {
            return Container(
              height: 58,
              width: 58,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: InkWell(
                onTap: () {
                  context.goNamed(AppRoute.profile.name);
                },
                child: value.faculty.profileImageUrl != null
                    ? Image.network(value.faculty.profileImageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, url, error) => _placeHolder())
                    : _placeHolder(),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _placeHolder() {
    return Image.asset(
      Utils.getAssetPng("img_profile"),
      fit: BoxFit.cover,
    );
  }

  Widget _remunerationListView(RemunerationController controller) {
    return ScrollConfiguration(
      behavior: NoGlowScrollBehaviour(),
      child: Expanded(
          child: controller.isInitialLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : _remunerationList(controller)),
    );
  }

  Widget _remunerationList(RemunerationController controller) {
    if (controller.allRemuneration.isEmpty) {
      return _emptyHolder();
    } else {
      return ListView.builder(
          controller: _scrollController,
          primary: false,
          shrinkWrap: true,
          itemCount: controller.currentRemuneration.length,
          padding: const EdgeInsets.only(bottom: 23),
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return CustomExpansionTile(
              //isExpanded: index == 0 ? true : null,
              remuneration: controller.currentRemuneration[index],
              controller: controller,
              index: index,
            );
          });
    }
  }

  String _getFormatedDate(DateTime currentDate) {
    String formattedDate = "";
    formattedDate = DateFormat("d EEEE y").format(currentDate);
    return formattedDate;
  }

  Widget _emptyHolder() {
    return Center(
      child: SizedBox(
        height: 249,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(
              Utils.getAssetSvg("img_remuneration_empty"),
              fit: BoxFit.contain,
            ),
            Text(
              "No Remuneration yet",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.emptyGrey,
                  fontSize: 16),
            )
          ],
        ),
      ),
    );
  }
}
