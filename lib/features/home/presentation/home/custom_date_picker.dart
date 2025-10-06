import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:month_year_picker/month_year_picker.dart';
import 'package:provider/provider.dart';

class CustomDatePicker extends StatefulWidget {
  final Function(String)? onPickedDate;
  const CustomDatePicker({Key? key, this.onPickedDate}) : super(key: key);

  @override
  _CustomDatePickerState createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  DatePickerController? controller;
  final _dateScrollController = ScrollController();
  int _selectedDateIndex = 0;
  /* int _currentIndex = 0; */ //index initial
  int _startIndex = 0;
  List<int> _datesOfCurrentMonth = [];

  int _selectedYear = 1;
  int _monthNow = 1;
  int _selectedMonth = 1;
  String _pickedDate = "";
  String pickedMonthYear = '';
  //DateTime? pickedMothyearDateFormat = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setInitData();
      _setPickedDate();
    });
  }

  @override
  void dispose() {
    super.dispose();
    _dateScrollController.dispose();
  }

  _setInitData() {
    pickedMonthYear =
        DateFormat('MMMM, y').format(controller!.pickedMothyearDateFormat!);
    var _now = controller!.pickedMothyearDateFormat!;
    _selectedYear = _now.year.toInt();
    _selectedMonth = _now.month.toInt();
    _monthNow = _now.month.toInt();
    _setDateArray();
    if (_datesOfCurrentMonth.isNotEmpty) {
      _selectedDateIndex = _now.day - 1;
      /* _currentIndex = _now.day - 1; */
      _startIndex = _now.day - 1;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _dateScrollController
            .jumpTo((_selectedDateIndex * 35) + (_selectedDateIndex * 10));
      });
    }
  }

  _setPickedDate() {
    var _dat = DateTime(_selectedYear, _selectedMonth,
        _datesOfCurrentMonth[_selectedDateIndex]);
    _pickedDate = DateFormat('yyyy-MM-dd').format(_dat);
    widget.onPickedDate!(_pickedDate);
  }

  _setDateArray() {
    int _totalDaysofMonth =
        _getNoDaysinMonth(DateTime(_selectedYear, _selectedMonth));
    _datesOfCurrentMonth =
        List<int>.generate(_totalDaysofMonth, (index) => index + 1);
  }

  int _getNoDaysinMonth(DateTime date) {
    var firstDayThisMonth = DateTime(date.year, date.month, date.day);
    var firstDayNextMonth = DateTime(firstDayThisMonth.year,
        firstDayThisMonth.month + 1, firstDayThisMonth.day);
    return firstDayNextMonth.difference(firstDayThisMonth).inDays;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DatePickerController>(builder: (context, value, child) {
      controller = value;
      if (value.isneedInit) {
        _setInitData();
        value.isneedInit = false;
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //_monthSelector(),
              _monthPicker(value)
            ]),
        verticalSpace(20),
        _dateListView(value),
      ]);
    });
  }

  Widget _dateListView(DatePickerController controller) {
    return Container(
      height: 45,
      alignment: Alignment.topLeft,
      child: Stack(children: [
        ListView.builder(
          controller: _dateScrollController,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          shrinkWrap: true,
          itemCount: _datesOfCurrentMonth.length,
          padding: const EdgeInsets.only(left: 30, right: 30),
          itemBuilder: (context, index) {
            return InkWell(
              highlightColor: Colors.transparent,
              focusColor: Colors.transparent,
              splashColor: Colors.transparent,
              child: Container(
                  height: 45,
                  width: 35,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.only(top: 7),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: _selectedDateIndex == index
                        ? AppColors.primaryColor
                        : AppColors.white,
                    border: Border.all(
                        color: _selectedDateIndex == index
                            ? AppColors.primaryColor
                            : AppColors.primaryColor),
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Column(children: [
                    Text(
                        DateFormat('EEEE')
                            .format(DateTime(
                                _selectedYear, _selectedMonth, index + 1))
                            .substring(0, 3),
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(
                                fontWeight: FontWeight.w500,
                                color: _selectedDateIndex == index
                                    ? AppColors.white
                                    : AppColors.lightGrey,
                                fontSize: 9)),
                    verticalSpace(2),
                    Text(
                      _datesOfCurrentMonth[index].toString(),
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!
                          .copyWith(
                              color: _selectedDateIndex == index
                                  ? AppColors.white
                                  : AppColors.primaryColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 12),
                    ),
                  ])),
              onTap: () {
                _selectedDateIndex = index;
                _setPickedDate();
                controller.updateState();
              },
            );
          },
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            height: 48,
            width: 25,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [
                    AppColors.white.withOpacity(0.1),
                    AppColors.white.withOpacity(0.3),
                    AppColors.white.withOpacity(0.7),
                    AppColors.white.withOpacity(0.9),
                    AppColors.white
                  ]),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            height: 48,
            width: 25,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.white.withOpacity(0.1),
                    AppColors.white.withOpacity(0.3),
                    AppColors.white.withOpacity(0.7),
                    AppColors.white.withOpacity(0.9),
                    AppColors.white
                  ]),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _monthPicker(DatePickerController controller) {
    return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 20,
            height: 12,
            child: TextButton(
                style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.center,
                    backgroundColor: AppColors.transparent,
                    foregroundColor: AppColors.green,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                onPressed: () {
                  DateTime pickedmonth = DateTime.now();
                  pickedmonth = DateTime(
                      controller.pickedMothyearDateFormat!.year,
                      controller.pickedMothyearDateFormat!.month - 1);
                  controller.pickedMothyearDateFormat = pickedmonth;
                  pickedMonthYear = DateFormat('MMMM, y').format(pickedmonth);
                  _selectedMonth = pickedmonth.month;
                  _selectedDateIndex = 0;
                  if (_selectedMonth == _monthNow &&
                      controller.pickedMothyearDateFormat?.year ==
                          DateTime.now().year) {
                    _selectedDateIndex = _startIndex;

                    _dateScrollController
                        .jumpTo((_selectedDateIndex * 45) + 15);
                    /* _currentIndex = _startIndex; */
                  } else {
                    /* _currentIndex = -1; */
                  }
                  _selectedYear = pickedmonth.year;
                  _setDateArray();
                  _setPickedDate();
                  _dateScrollController.jumpTo(0);
                  _setPickedDate();
                  controller.updateState();
                },
                child: Image.asset(
                  Utils.getAssetPng("ic_right_arrow"),
                  fit: BoxFit.cover,
                  color: AppColors.backArrowGrey,
                  alignment: Alignment.center,
                )),
          ),
          horizontalSpace(13),
          InkWell(
            onTap: (() async {
              DateTime? pickedmonth;
              pickedmonth = await showMonthYearPicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1960),
                  lastDate: DateTime(2101),
                  builder: (BuildContext context, Widget? child) {
                    return Theme(
                        child: child!,
                        data: ThemeData.light().copyWith(
                          colorScheme: const ColorScheme.light(
                            primary: AppColors.primaryColor,
                            secondary: AppColors.primaryColor,
                          ),
                          textTheme: GoogleFonts.montserratTextTheme(),
                        ));
                  });
              if (pickedmonth != null) {
                pickedMonthYear = DateFormat('MMMM, y').format(pickedmonth);
                controller.pickedMothyearDateFormat = pickedmonth;

                _selectedMonth = pickedmonth.month;
                _selectedDateIndex = 0;
                if (_selectedMonth == _monthNow &&
                    controller.pickedMothyearDateFormat?.year ==
                        DateTime.now().year) {
                  _selectedDateIndex = _startIndex;
                  _dateScrollController.jumpTo((_selectedDateIndex * 45) + 15);
                  /* _currentIndex = _startIndex; */
                } else {
                  /* _currentIndex = -1; */
                  _dateScrollController.jumpTo(0);
                }
                _selectedYear = pickedmonth.year;

                _setDateArray();
                _setPickedDate();
                controller.updateState();
              }
            }),
            child: Text(
              pickedMonthYear,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: AppColors.lightGrey,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                  ),
            ),
          ),
          horizontalSpace(13),
          SizedBox(
            width: 20,
            height: 12,
            child: TextButton(
                style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.center,
                    backgroundColor: AppColors.transparent,
                    foregroundColor: AppColors.green,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                onPressed: () {
                  controller.pickedMothyearDateFormat = DateTime(
                      controller.pickedMothyearDateFormat!.year,
                      controller.pickedMothyearDateFormat!.month + 1);
                  pickedMonthYear = DateFormat('MMMM, y')
                      .format(controller.pickedMothyearDateFormat!);

                  _selectedMonth = controller.pickedMothyearDateFormat!.month;
                  _selectedDateIndex = 0;
                  if (_selectedMonth == _monthNow &&
                      controller.pickedMothyearDateFormat?.year ==
                          DateTime.now().year) {
                    _selectedDateIndex = _startIndex;
                    _dateScrollController
                        .jumpTo((_selectedDateIndex * 45) + 15);
                    /* _currentIndex = _startIndex; */
                  } else {
                    /* _currentIndex = -1; */
                  }
                  _selectedYear = controller.pickedMothyearDateFormat!.year;
                  _setDateArray();
                  _setPickedDate();

                  _dateScrollController.jumpTo(0);
                  controller.updateState();
                },
                child: Image.asset(
                  Utils.getAssetPng("ic_left_arrow (2)"),
                  fit: BoxFit.cover,
                  color: AppColors.backArrowGrey,
                  alignment: Alignment.center,
                )),
          ),
        ]);
  }
}

class DatePickerController extends ChangeNotifier {
  bool isneedInit = false;
  DateTime? pickedMothyearDateFormat = DateTime.now();

  updatePickedDate(DateTime dt) {
    pickedMothyearDateFormat = dt;
    isneedInit = true;
    notifyListeners();
  }

  updateState() {
    notifyListeners();
  }
}
