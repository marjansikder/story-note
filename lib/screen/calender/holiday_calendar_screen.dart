import 'dart:collection';

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:story_notes/utils/colors.dart';
import 'package:story_notes/utils/text_style.dart';
import 'package:story_notes/widgets/app_bar.dart';
import 'package:table_calendar/table_calendar.dart';

/// Event class to represent an event
class Event {
  final String holidayBn;
  final String holidayEn;

  const Event(this.holidayBn, this.holidayEn);
}

// Example data
final kToday = DateTime.now();
final kFirstDay = DateTime(kToday.year, 1, 1);
final kLastDay = DateTime(2027, 12, 31);

// Sample events
final kEvents = LinkedHashMap<DateTime, List<Event>>(
  equals: isSameDay,
  hashCode: (DateTime key) => key.day * 1000000 + key.month * 10000 + key.year,
)..addAll({

    /// YEAR : 2025
    DateTime(2025, 2, 15): [Event('শবে বরাত', 'Shab e-Barat')],
    DateTime(2025, 2, 21): [Event('আন্তর্জাতিক মাতৃভাষা দিবস', 'International Mother Language Day')],
    DateTime(2025, 3, 26): [Event('স্বাধীনতা দিবস', 'Independence Day')],
    DateTime(2025, 3, 28): [Event('শবে কদর', 'Shab e-Qadr')],
    DateTime(2025, 3, 29): [Event('ঈদুল ফিতরের ছুটি', 'Eid ul-Fitr Holiday')],
    DateTime(2025, 3, 30): [Event('ঈদুল ফিতরের ছুটি', 'Eid ul-Fitr Holiday')],
    DateTime(2025, 3, 31): [Event('ঈদুল ফিতরের ছুটি', 'Eid ul-Fitr Holiday')],
    DateTime(2025, 4, 1): [Event('ঈদুল ফিতরের ছুটি', 'Eid ul-Fitr Holiday')],
    DateTime(2025, 4, 2): [Event('ঈদুল ফিতরের ছুটি', 'Eid ul-Fitr Holiday')],
    DateTime(2025, 4, 14): [Event('পহেলা বৈশাখ', 'Pahela Baishakh')],
    DateTime(2025, 5, 1): [Event('মে দিবস', 'May Day')],
    DateTime(2025, 5, 11): [Event('বুদ্ধ পূর্ণিমা', 'Buddha Purnima')],
    DateTime(2025, 6, 5): [Event('ঈদুল আযহার ছুটি', 'Eid al-Adha Holiday')],
    DateTime(2025, 6, 7): [Event('ঈদুল আযহার ছুটি', 'Eid al-Adha Holiday')],
    DateTime(2025, 6, 8): [Event('ঈদুল আযহার ছুটি', 'Eid al-Adha Holiday')],
    DateTime(2025, 6, 9): [Event('ঈদুল আযহার ছুটি', 'Eid al-Adha Holiday')],
    DateTime(2025, 6, 10): [Event('ঈদুল আযহার ছুটি', 'Eid al-Adha Holiday')],
    DateTime(2025, 7, 6): [Event('আশুরা', 'Ashura')],
    DateTime(2025, 8, 16): [Event('জন্মাষ্টমী', 'Janmashtami')],
    DateTime(2025, 9, 5): [Event('ঈদে মিলাদুন্নবী', 'Eid e-Milad-un Nabi')],
    DateTime(2025, 10, 1): [Event('দুর্গাপূজা', 'Durga Puja')],
    DateTime(2025, 10, 2): [Event('দুর্গাপূজা', 'Durga Puja')],
    DateTime(2025, 12, 16): [Event('বিজয় দিবস', 'Victory Day')],
    DateTime(2025, 12, 25): [Event('বড়দিন', 'Christmas Day')],

    /// YEAR : 2026
    DateTime(2026, 2, 21): [Event('আন্তর্জাতিক মাতৃভাষা দিবস', 'International Mother Language Day')],
    DateTime(2026, 3, 19): [Event('ঈদুল ফিতরের ছুটি', 'Eid-ul-Fitr Holiday')],
    DateTime(2026, 3, 20): [Event('ঈদুল ফিতরের ছুটি', 'Eid-ul-Fitr Holiday')],
    DateTime(2026, 3, 22): [Event('ঈদুল ফিতরের ছুটি', 'Eid-ul-Fitr Holiday')],
    DateTime(2026, 3, 23): [Event('ঈদুল ফিতরের ছুটি', 'Eid-ul-Fitr Holiday')],
    DateTime(2026, 3, 26): [Event('স্বাধীনতা ও জাতীয় দিবস', 'Independence Day')],
    DateTime(2026, 4, 14): [Event('পহেলা বৈশাখ', 'Bangla New Year')],
    DateTime(2026, 5, 1): [Event('মে দিবস', 'May Day')],
    DateTime(2026, 5, 11): [Event('বুদ্ধ পূর্ণিমা', 'Buddha Purnima')],
    DateTime(2026, 3, 20): [Event('জুমাতুল বিদা', 'Jumatul Bida')],
    DateTime(2026, 3, 21): [Event('ঈদুল ফিতর', 'Eid ul-Fitr')],
    DateTime(2026, 2, 4): [Event('শবে বরাত', 'Shab-e-Barat')],
    DateTime(2026, 3, 17): [Event('শবে কদর', 'Shab-e-Qadr')],
    DateTime(2026, 5, 26): [Event('ঈদুল আযহার ছুটি', 'Eid-ul-Adha Holiday')],
    DateTime(2026, 5, 27): [Event('ঈদুল আযহার ছুটি', 'Eid-ul-Adha Holiday')],
    DateTime(2026, 5, 28): [Event('ঈদুল আযহা', 'Eid ul-Adha')],
    DateTime(2026, 5, 29): [Event('ঈদুল আযহার ছুটি', 'Eid-ul-Adha Holiday')],
    DateTime(2026, 5, 30): [Event('ঈদুল আযহার ছুটি', 'Eid-ul-Adha Holiday')],
    DateTime(2026, 5, 31): [Event('ঈদুল আযহার ছুটি', 'Eid-ul-Adha Holiday')],
    DateTime(2026, 6, 26): [Event('আশুরা', 'Ashura')],
    DateTime(2026, 8, 5): [Event('গণঅভ্যুত্থান দিবস', 'Mass Uprising Day')],
    DateTime(2026, 8, 26): [Event('ঈদে মিলাদুন্নবী (সা.)', 'Eid-e-Milad-un-Nabi')],
    DateTime(2026, 9, 4): [Event('জন্মাষ্টমী', 'Janmashtami')],
    DateTime(2026, 10, 20): [Event('দুর্গাপূজা - মহানবমী', 'Durga Puja (Mahanabami)')],
    DateTime(2026, 10, 21): [Event('দুর্গা পূজা - বিজয়া দশমী', 'Durga Puja (Bijoya Dashami)')],
    DateTime(2026, 12, 16): [Event('বিজয় দিবস', 'Victory Day')],
    DateTime(2026, 12, 25): [Event('বড়দিন', 'Christmas Day')],

    /// YEAR: 2027
    DateTime(2027, 1, 24): [Event('শবে বরাত', 'Shab-e-Barat')],
    DateTime(2027, 2, 21): [Event('আন্তর্জাতিক মাতৃভাষা দিবস', 'International Mother Language Day')],
    DateTime(2027, 3, 5): [Event('জুমাতুল বিদা', 'Jumatul Bida')],
    DateTime(2027, 3, 6): [Event('শবে কদর', 'Shab-e-Qadr')],
    DateTime(2027, 3, 9): [Event('ঈদুল ফিতর', 'Eid ul-Fitr')],
    DateTime(2027, 3, 10): [Event('ঈদুল ফিতরের ছুটি', 'Eid-ul-Fitr Holiday')],
    DateTime(2027, 3, 11): [Event('ঈদুল ফিতরের ছুটি', 'Eid-ul-Fitr Holiday')],
    DateTime(2027, 3, 26): [Event('স্বাধীনতা ও জাতীয় দিবস', 'Independence Day')],
    DateTime(2027, 4, 14): [Event('পহেলা বৈশাখ', 'Bangla New Year')],
    DateTime(2027, 5, 1): [Event('মে দিবস', 'May Day')],
    DateTime(2027, 5, 16): [Event('ঈদুল আযহার ছুটি', 'Eid-ul-Adha Holiday')],
    DateTime(2027, 5, 17): [Event('ঈদুল আযহা', 'Eid ul-Adha')],
    DateTime(2027, 5, 18): [Event('ঈদুল আযহার ছুটি', 'Eid-ul-Adha Holiday')],
    DateTime(2027, 5, 20): [Event('বুদ্ধ পূর্ণিমা', 'Buddha Purnima')],
    DateTime(2027, 6, 15): [Event('আশুরা', 'Ashura')],
    DateTime(2027, 8, 5): [Event('গণঅভ্যুত্থান দিবস', 'Mass Uprising Day')],
    DateTime(2027, 8, 15): [Event('ঈদে মিলাদুন্নবী (সা.)', 'Eid-e-Milad-un-Nabi')],
    DateTime(2027, 8, 24): [Event('জন্মাষ্টমী', 'Janmashtami')],
    DateTime(2027, 10, 10): [Event('দুর্গা পূজা - বিজয়া দশমী', 'Durga Puja (Bijoya Dashami)')],
    DateTime(2027, 12, 16): [Event('বিজয় দিবস', 'Victory Day')],
    DateTime(2027, 12, 25): [Event('বড়দিন', 'Christmas Day')],
  });

List<DateTime> daysInRange(DateTime start, DateTime end) {
  final days = <DateTime>[];
  for (int i = 0; start.add(Duration(days: i)).isBefore(end); i++) {
    days.add(start.add(Duration(days: i)));
  }
  days.add(end);
  return days;
}

String formatDateTime(DateTime dateTime) {
  return DateFormat("dd/MM/yyyy").format(dateTime);
}

/// Main widget
class HolidayCalender extends StatefulWidget {
  const HolidayCalender({super.key});

  @override
  State<HolidayCalender> createState() => _HolidayCalenderState();
}

class _HolidayCalenderState extends State<HolidayCalender> {
  late final ValueNotifier<List<Event>> _selectedEvents;
  final ValueNotifier<bool> _showResetButtonNotifier =
      ValueNotifier<bool>(false);

  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    _showResetButtonNotifier.dispose();
    super.dispose();
  }

  List<Event> _getEventsForDay(DateTime day) {
    return kEvents[day] ?? [];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _showResetButtonNotifier.value = true;
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
    _selectedEvents.value = _getEventsForDay(selectedDay);
  }

  void _resetToCurrentDay() {
    setState(() {
      _showResetButtonNotifier.value = false;
      _selectedDay = DateTime.now();
      _focusedDay = DateTime.now();
      _selectedEvents.value = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    String resultedDate =
        DateFormat("dd/MM/yyyy").format(_selectedDay ?? DateTime.now());
    return Scaffold(
      backgroundColor: AppColors.kBgColor.withOpacity(.3),
      appBar: CustomAppBarWithShadow(title: 'Holiday ${_focusedDay.year}'),
      body: Column(
        children: [
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Container(
              padding: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.0),
                color: AppColors.kWhiteColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(.3),
                    offset: Offset(0.0, 1.0), //(x,y)
                    blurRadius: 6.0,
                  ),
                ],
              ),
              child: TableCalendar<Event>(
                locale: 'en_US',
                headerStyle: HeaderStyle(
                    //headerMargin: EdgeInsets.only(left: 8, right: 8, bottom: 12, top: 8),
                    headerPadding: EdgeInsets.only(left: 8, right: 8),
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle:
                        TextStyle(fontSize: 16, color: AppColors.kBrown),
                    decoration: BoxDecoration(
                      color: AppColors.kWarningToastBgColor.withOpacity(.8),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(5),
                        topLeft: Radius.circular(5),
                      ),
                    )),
                firstDay: kFirstDay,
                lastDay: kLastDay,
                focusedDay: _focusedDay,
                pageAnimationCurve: Curves.easeInOutCubic,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                calendarFormat: _calendarFormat,
                eventLoader: _getEventsForDay,
                startingDayOfWeek: StartingDayOfWeek.sunday,
                weekendDays: [DateTime.friday, DateTime.saturday],
                daysOfWeekHeight: 40,
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: TextStyle(color: AppColors.kBrown),
                  weekendStyle: TextStyle(color: Colors.red),
                ),
                holidayPredicate: (day) {
                  return day.weekday == DateTime.friday ||
                      day.weekday == DateTime.saturday;
                },
                calendarStyle: CalendarStyle(
                    markerSize: 0,
                    outsideDaysVisible: false,
                    canMarkersOverflow: false,
                    selectedTextStyle: TextStyle(color: Colors.white),
                    todayDecoration: BoxDecoration(
                      color: AppColors.kPending.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                    defaultDecoration: BoxDecoration(
                      shape: BoxShape.circle,
                    )),
                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context, day, events) {
                    if (events.isNotEmpty && day != _selectedDay) {
                      return Center(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.13),
                            shape: BoxShape.circle,
                          ),
                          padding: day.day < 10
                              ? const EdgeInsets.symmetric(
                                  horizontal: 16.0, vertical: 14)
                              : const EdgeInsets.all(12.0),
                          child: Text(
                            '${day.day}',
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    }
                    return null;
                  },
                  selectedBuilder: (context, day, focusedDay) {
                    return Center(
                      child: Container(
                        decoration: _selectedDay == day
                            ? BoxDecoration(
                                //color: AppColors.kPending.withOpacity(0.4),
                                border: Border.all(color: AppColors.kPending),
                                shape: BoxShape.circle,
                              )
                            : BoxDecoration(
                                color: AppColors.kPending,
                                shape: BoxShape.circle,
                              ),
                        padding: day.day < 10
                            ? const EdgeInsets.all(16.0)
                            : const EdgeInsets.all(12.0),
                        child: Text(
                          '${day.day}',
                          style: TextStyle(
                              color: _selectedDay == day
                                  ? AppColors.kPending
                                  : AppColors.kWhiteColor),
                        ),
                      ),
                    );
                  },
                  holidayBuilder: (context, day, focusedDay) {
                    if (day.weekday == DateTime.friday ||
                        day.weekday == DateTime.saturday) {
                      return Center(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.03),
                            shape: BoxShape.circle,
                          ),
                          padding: day.day < 10
                              ? EdgeInsets.all(16.0)
                              : EdgeInsets.all(12.0),
                          child: Text(
                            '${day.day}',
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    }
                    return null; // Default rendering for other days
                  },
                ),
                onDaySelected: _onDaySelected,
                onFormatChanged: (format) {
                  if (_calendarFormat != format) {
                    setState(() {
                      _calendarFormat = format;
                    });
                  }
                },
                onPageChanged: (focusedDay) {
                  setState(() {
                    _focusedDay = focusedDay;
                    _showResetButtonNotifier.value = true;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 8.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            child: Container(
              height: 25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: AppColors.kWarningToastBgColor.withOpacity(.7),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/icons/Holiday.png",
                      height: 12, color: AppColors.kBrown.withOpacity(.6)),
                  const SizedBox(width: 5),
                  Text(resultedDate,
                      style: getCustomTextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: AppColors.kBrown)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          Expanded(
            child: ValueListenableBuilder<List<Event>>(
              valueListenable: _selectedEvents,
              builder: (context, value, _) {
                return ListView.builder(
                  itemCount: value.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 8.0, vertical: 4.0),
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: AppColors.kWarningToastBgColor.withOpacity(.7),
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(value[index].holidayEn,
                                style: getTextStyle(
                                    16, FontWeight.normal, Colors.black)),
                            Text(value[index].holidayBn,
                                style: getTextStyle(
                                    14, FontWeight.normal, AppColors.kBrown)),
                            SizedBox(height: 6)
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12.0),
          ValueListenableBuilder<bool>(
            valueListenable: _showResetButtonNotifier,
            builder: (context, showResetButton, _) {
              return showResetButton
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: InkWell(
                            onTap: _resetToCurrentDay,
                            child: Container(
                              width: 70,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: AppColors.kWarningToastBgColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(.3),
                                    offset: Offset(0.0, 3.0), //(x,y)
                                    blurRadius: 6.0,
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Text(
                                  'Today',
                                  style: TextStyle(
                                      color: AppColors.kBrown, fontSize: 14),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
