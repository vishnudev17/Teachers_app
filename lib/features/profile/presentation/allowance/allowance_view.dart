import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/custom_back_button.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/ui/add_allowance_extra_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/allowance/allowance_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/custom_sliver_delegate.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AllowanceView extends StatefulWidget {
  const AllowanceView({super.key});

  @override
  State<AllowanceView> createState() => _AllowanceViewState();
}

class _AllowanceViewState extends State<AllowanceView> {
  AllowanceController? controller;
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
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AllowanceController>(
            create: (_) => AllowanceController()),
      ],
      child: Consumer<AllowanceController>(builder: (context, value, child) {
        controller = value;
        return Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: AppColors.white,
          body: SafeArea(
              child: Container(
            child: Stack(
              children: [
                ScrollConfiguration(
                  behavior: NoGlowScrollBehaviour(),
                  child:
                      CustomScrollView(controller: _scrollController, slivers: [
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: SliverAppBarDelegate(
                          minHeight: 90,
                          maxHeight: 90,
                          child: _titleCard(value)),
                    ),
                    SliverList(
                        delegate: SliverChildListDelegate([
                      _allowanceListView(value),
                      value.isLoading
                          ? const Center(
                              child: CircularProgressIndicator(),
                            )
                          : const SizedBox()
                    ]))
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20, bottom: 17),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: _addButton(value),
                  ),
                )
              ],
            ),
          )),
        );
      }),
    );
  }

  Widget _addButton(AllowanceController controller) {
    return SizedBox(
      height: 55,
      width: 55,
      child: FloatingActionButton(
        heroTag: "addNewAllowance",
        onPressed: () {
          context.goNamed(AppRoute.addNewAllowance.name,
              extra:
                  AddNewAllowanceExtraModel(allowanceController: controller));
        },
        elevation: 2.7,
        backgroundColor: AppColors.primaryColor,
        child: const SizedBox(
            height: 64,
            width: 64,
            child: Icon(
              Icons.add,
              color: AppColors.white,
              size: 30,
            )),
      ),
    );
  }

  Widget _titleCard(AllowanceController controller) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CustomBackButton(),
          horizontalSpace(20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Allowance Sheet",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.titleBlack,
                    fontSize: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _allowanceListView(AllowanceController controller) {
    return controller.isInitialLoading
        ? const Padding(
            padding: EdgeInsets.only(top: 190),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          )
        : _allowanceList(controller);
  }

  Widget _allowanceList(AllowanceController controller) {
    if (controller.allAllowance.isEmpty) {
      return _emptyHolder();
    } else {
      return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          primary: true,
          shrinkWrap: true,
          itemCount: controller.currentAllowence.length,
          padding:
              const EdgeInsets.only(left: 30, right: 30, bottom: 70, top: 10),
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return _allowanceListTile(
                index, controller, controller.currentAllowence[index]);
          });
    }
  }

  Widget _allowanceListTile(
      int index, AllowanceController controller, AllowanceModel allowance) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: AppColors.profileGrey,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 18),
            child: _headerSection(index, controller, allowance),
          ),
          verticalSpace(11),
          customDivider(),
          verticalSpace(10),
          _dateRow("Start Date", allowance.startDate!),
          verticalSpace(8),
          _dateRow("End Date", allowance.endDate!),
          verticalSpace(10),
          customDivider(),
          verticalSpace(12),
          _allowanceRow(
              "Allowance", _getFormattedDecimalPattern(allowance.allowance!))
        ],
      ),
    );
  }

  Widget _headerSection(
      int index, AllowanceController controller, AllowanceModel allowance) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titleStatusRow(controller, allowance),
        controller.getAllowanceTypeFromId(allowance.allowanceType!).value == 0
            ? const SizedBox()
            : verticalSpace(8),
        _subtitleDateRow(controller, allowance)
      ],
    );
  }

  Widget _titleStatusRow(
      AllowanceController controller, AllowanceModel allowance) {
    return Row(
      children: [
        Expanded(
            child: controller
                        .getAllowanceTypeFromId(allowance.allowanceType!)
                        .value ==
                    0
                ? const SizedBox()
                : Text(
                    //"Travel allowance",
                    controller
                        .getAllowanceTypeFromId(allowance.allowanceType!)
                        .key!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.titleBlack,
                        fontSize: 14),
                  )),
        _allowanceStatus(allowance),
      ],
    );
  }

  Widget _subtitleDateRow(
      AllowanceController controller, AllowanceModel allowance) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            allowance.description!,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: controller
                            .getAllowanceTypeFromId(allowance.allowanceType!)
                            .value ==
                        0
                    ? FontWeight.w500
                    : FontWeight.w400,
                color: AppColors.titleBlack,
                fontSize: 12),
          ),
        ),
        horizontalSpace(5),
        Text(
          _getFormatedYerMonth(DateTime.parse(allowance.startDate!)),
          maxLines: 1,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.titleBlack.withOpacity(0.85),
              fontSize: 10),
        )
      ],
    );
  }

  Widget _emptyHolder() {
    return Padding(
      padding: const EdgeInsets.only(top: 190),
      child: Center(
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
                "No Allowance yet",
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
      ),
    );
  }

  String _getFormatedDate(DateTime currentDate) {
    String formattedDate = "";
    formattedDate = DateFormat("d EEEE").format(currentDate);
    return formattedDate;
  }

  String _getFormatedYerMonth(DateTime currentDate) {
    String formattedDate = "";
    formattedDate = DateFormat("MMMM y").format(currentDate);
    return formattedDate;
  }

  Widget _dateRow(String label, String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.titleBlack,
                  fontSize: 12),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: AutoSizeText(
                _getFormatedDate(DateTime.parse(date)),
                maxLines: 1,
                minFontSize: 8,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.titleBlack,
                    fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _allowanceRow(String label, String amount) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 18),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.titleBlack,
                  fontSize: 12),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: AutoSizeText(
                amount,
                maxLines: 1,
                minFontSize: 8,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.titleBlack,
                    fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget customDivider() {
    return const Divider(
      color: AppColors.dividerGrey,
    );
  }

  Widget _allowanceStatus(AllowanceModel allowance) {
    return _getAllowanceStatus(allowance.status!).isNotEmpty
        ? Column(
            children: [
              verticalSpace(11),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                        color: _getAllowanceStatusColor(allowance.status!),
                        shape: BoxShape.circle),
                  ),
                  horizontalSpace(6),
                  Text(
                    _getAllowanceStatus(allowance.status!),
                    maxLines: 1,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.titleBlack,
                        fontSize: 10),
                  )
                ],
              ),
            ],
          )
        : const SizedBox();
  }

  String _getAllowanceStatus(int status) {
    String value = "";
    switch (status) {
      case 1:
        value = "Created";
        break;
      case 2:
        value = "Approved";
        break;
      case 3:
        value = "Declined";
        break;
      default:
        value = "";
    }
    return value;
  }

  Color _getAllowanceStatusColor(int status) {
    Color clr = AppColors.arrowDarkGrey;
    switch (status) {
      case 1:
        clr = AppColors.statusYellow;
        break;
      case 2:
        clr = AppColors.examGreen;
        break;
      case 4:
        clr = Colors.redAccent;
        break;
      default:
        clr = AppColors.arrowDarkGrey;
    }
    return clr;
  }

  String _getFormattedDecimalPattern(num number) {
    String formatted = "";
    NumberFormat numberFormat = NumberFormat('#,##,###.00');
    formatted = number != 0 ? numberFormat.format(number) : "0";
    return formatted;
  }
}
