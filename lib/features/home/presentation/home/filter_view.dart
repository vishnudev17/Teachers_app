import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/ui/filter_item_model.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';

class FilterView extends StatefulWidget {
  final Function(List<int>, List<int>)? filter;
  const FilterView({
    super.key,
    this.filter,
  });

  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> {
  List<FilterItemModel> mainFilters = [
    FilterItemModel(name: "All"),
    FilterItemModel(name: "Exam"),
    FilterItemModel(name: "Courses", subItems: [
      "A2",
      "B1",
    ]),
  ];

  List<FilterItemModel> filter = [];
  List<int> subFilters = [];

  double width = 0;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return SimpleDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      children: [items()],
    );
  }

  Widget items() {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
                mainFilters.length, (index) => _mainFilterRow(index)),
          ),
          _applyButton(),
        ],
      ),
    );
  }

  Widget _mainFilterRow(int index) {
    return mainFilters[index].subItems != null
        ? _filterWithSub(index)
        : Container(
            margin: const EdgeInsets.only(bottom: 13),
            child: InkWell(
              highlightColor: AppColors.transparent,
              splashColor: AppColors.transparent,
              onTap: () {
                addFilter(index);
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      addFilter(index);
                    },
                    child: Container(
                      height: 12,
                      width: 12,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: AppColors.filterLightGreen),
                      child: filter.contains(mainFilters[index])
                          ? const Icon(
                              Icons.check,
                              color: AppColors.backArrowGrey,
                              size: 8.5,
                            )
                          : const SizedBox(),
                    ),
                  ),
                  horizontalSpace(15),
                  Text(
                    mainFilters[index].name!,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.filterTextGreen,
                        fontSize: 11),
                  ),
                ],
              ),
            ),
          );
  }

  Widget _filterWithSub(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      child: Column(
        children: [
          InkWell(
            highlightColor: AppColors.transparent,
            splashColor: AppColors.transparent,
            onTap: () {
              addFilter(index);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    addFilter(index);
                  },
                  child: Container(
                    height: 12,
                    width: 12,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: AppColors.filterLightGreen),
                    child: filter.contains(mainFilters[index])
                        ? const Icon(
                            Icons.check,
                            color: AppColors.backArrowGrey,
                            size: 8.5,
                          )
                        : const SizedBox(),
                  ),
                ),
                horizontalSpace(15),
                Text(
                  mainFilters[index].name!,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.filterTextGreen,
                      fontSize: 11),
                ),
              ],
            ),
          ),
          verticalSpace(13),
          Column(
            children: List.generate(mainFilters[index].subItems!.length,
                (subindex) => subitemsTile(index, subindex, subFilters)),
          )
        ],
      ),
    );
  }

  List<int> setupSubFilter(List<int> subFilt, int currentIndex) {
    List<int> filterDt = [];
    for (int i = 0; i < mainFilters[currentIndex].subItems!.length; i++) {
      filterDt.add(i);
    }
    return filterDt;
  }

  Widget subitemsTile(int index, int subIndex, List<int> subfilterList) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: InkWell(
        highlightColor: AppColors.transparent,
        splashColor: AppColors.transparent,
        onTap: () {
          addSubFilter(subIndex, index);
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 10,
              width: 10,
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: AppColors.filterLightGreen),
              child: subfilterList.contains(subIndex)
                  ? Container(
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.backArrowGrey, width: 0.8)),
                    )
                  : const SizedBox(),
            ),
            horizontalSpace(10),
            Text(
              mainFilters[index].subItems![subIndex],
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.filterTextGreen,
                  fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  addFilter(index) {
    setState(() {
      if (mainFilters[index].subItems == null) {
        if (filter.contains(mainFilters[index])) {
          filter.remove(mainFilters[index]);
        } else {
          filter.add(mainFilters[index]);
        }
      } else {
        if (filter.contains(mainFilters[index])) {
          filter.remove(mainFilters[index]);
          for (int i = 0; i < mainFilters[index].subItems!.length; i++) {
            subFilters.remove(i);
          }
        } else {
          filter.add(mainFilters[index]);
          subFilters = setupSubFilter(subFilters, index);
        }
      }
    });
  }

  addSubFilter(int subIndex, int mainIndex) {
    setState(() {
      if (subFilters.contains(subIndex)) {
        subFilters.remove(subIndex);
      } else {
        subFilters.add(subIndex);
      }
      if (subFilters.length == mainFilters[mainIndex].subItems!.length) {
        filter.add(mainFilters[mainIndex]);
        subFilters = [];
        subFilters = setupSubFilter(subFilters, mainIndex);
      } else {
        filter.remove(mainFilters[mainIndex]);
      }
    });
  }

  Widget _applyButton() {
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10))),
      //padding: const EdgeInsets.symmetric(vertical: 17),
      child: SizedBox(
        width: 66,
        height: 27,
        child: TextButton(
          style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              alignment: Alignment.center,
              backgroundColor: AppColors.primaryColor,
              foregroundColor: AppColors.green,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
          onPressed: () async {
            context.pop();
          },
          child: Text(
            "Apply",
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.white,
                fontSize: 9),
          ),
        ),
      ),
    );
  }
}
