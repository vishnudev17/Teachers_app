import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/model/models/remuneration_bills_model.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/presentation/remuneration/remuneration_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:intl/intl.dart';

class CustomExpansionTile extends StatefulWidget {
  final int index;
  final RemunerationBillsModel remuneration;
  final RemunerationController controller;
  final bool? isExpanded;
  const CustomExpansionTile(
      {Key? key,
      this.isExpanded,
      required this.controller,
      required this.remuneration,
      required this.index})
      : super(key: key);

  @override
  _CustomExpansionTileState createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  bool isExpanded = false;
  @override
  void initState() {
    isExpanded = widget.isExpanded ?? false;

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7.5),
      child: ClipPath(
        clipper: ShapeBorderClipper(
            shape: isExpanded
                ? const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18)))
                : RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18))),
        child: Theme(
          data: ThemeData(
              dividerColor: Colors.transparent,
              splashColor: AppColors.primaryColor.withOpacity(.2),
              highlightColor: AppColors.primaryColor.withOpacity(.1)),
          child: ListTileTheme(
            contentPadding: EdgeInsets.zero,
            style: ListTileStyle.drawer,
            shape: isExpanded
                ? const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18)))
                : RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)),
            tileColor:
                isExpanded ? AppColors.profileGrey : AppColors.profileGrey,
            child: ExpansionTile(
                initiallyExpanded: isExpanded,
                onExpansionChanged: (value) async {
                  await Future.delayed(const Duration(milliseconds: 100));
                  setState(() {
                    isExpanded = value;
                  });
                },
                tilePadding: const EdgeInsets.only(
                    left: 20, right: 20, top: 12, bottom: 12),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        _downloadButton(),
                        horizontalSpace(21),
                        RotatedBox(
                          quarterTurns: isExpanded ? 2 : 0,
                          child: Image.asset(
                            Utils.getAssetPng("ic_down_arrow"),
                            height: 6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      // "November Payslip Details ",
                      "${_getMonth(widget.remuneration.month!)} Payslip Details ",
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.titleBlack,
                          fontSize: 12),
                    ),
                    verticalSpace(8),
                    Text(
                      // "03 November 2022",
                      _getFormatedDate(widget.remuneration.createdDate!),
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppColors.lightGrey,
                          fontSize: 9),
                    ),
                  ],
                ),
                children: [_expansionContent()]),
          ),
        ),
      ),
    );
  }

  Widget _expansionContent() {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.profileGrey,
          borderRadius: isExpanded
              ? const BorderRadius.only(
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18))
              : null),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customDivider(),
          verticalSpace(11),
          _expansionTitle(),
          verticalSpace(22),
          _slipAmountContent(),
          verticalSpace(15),
          customDivider(),
          verticalSpace(12),
          _paidAmountRow("Paid/ Month",
              _getFormattedDecimalPattern(widget.remuneration.netPayable!))
        ],
      ),
    );
  }

  Widget _slipAmountContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _slipAmountRow("Gross Amount",
              _getFormattedDecimalPattern(widget.remuneration.grossAmount!)),
          verticalSpace(15),
          _slipAmountRow(
              "Deductions Total",
              _getFormattedDecimalPattern(
                  widget.remuneration.deductableAmount!)),
          verticalSpace(15),
          _slipAmountRow("Net Payable",
              _getFormattedDecimalPattern(widget.remuneration.netPayable!)),
        ],
      ),
    );
  }

  Widget _downloadButton() {
    return widget.controller.isFileDowloading &&
            widget.index == widget.controller.currentPaySlipid
        ? const SizedBox(
            height: 27,
            width: 27,
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: AppColors.primaryColor,
              ),
            ),
          )
        : SizedBox(
            height: 27,
            width: 27,
            child: TextButton(
              style: TextButton.styleFrom(
                alignment: Alignment.center,
                foregroundColor: AppColors.titleBlack,
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
                backgroundColor: AppColors.primaryColor,
              ),
              onPressed: () {
                widget.controller.currentPaySlipid = widget.index;
                widget.controller.downloadPaySlip(widget.remuneration);
              },
              child: Image.asset(
                Utils.getAssetPng("ic_pdf_btn"),
                fit: BoxFit.cover,
              ),
            ),
          );
  }

  Widget _slipAmountRow(String label, String amount) {
    return Row(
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
              amount,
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
    );
  }

  Widget _paidAmountRow(String label, String amount) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 14),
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

  Widget _expansionTitle() {
    return Center(
      child: Text(
        "Summary Charges",
        maxLines: 1,
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
            fontSize: 12),
      ),
    );
  }

  Widget customDivider() {
    return const Divider(
      color: AppColors.dividerGrey,
    );
  }

  String _getFormatedDate(String dateDt) {
    DateTime dt = DateTime.parse(dateDt);
    String formattedDate = "";
    formattedDate = DateFormat("d MMMM y").format(dt);
    return formattedDate;
  }

  String _getMonth(int monthDt) {
    DateTime dt = DateTime(0, monthDt);
    String formattedDate = "";
    formattedDate = DateFormat("MMMM").format(dt);
    return formattedDate;
  }

  String _getFormattedDecimalPattern(num number) {
    String formatted = "";
    NumberFormat numberFormat = NumberFormat('#,##,000.00');
    formatted = number != 0 ? numberFormat.format(number) : "0";
    return formatted;
  }
}
