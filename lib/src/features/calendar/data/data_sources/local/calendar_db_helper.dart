import 'dart:developer';

import 'package:aman_mobile/src/features/calendar/data/models/calendar_day_model.dart';
import 'package:aman_mobile/src/features/calendar/data/models/date_model.dart';
import 'package:aman_mobile/src/features/calendar/data/models/gregorian_date_model.dart';
import 'package:aman_mobile/src/features/calendar/data/models/hijri_date_model.dart';
import 'package:aman_mobile/src/features/calendar/data/models/timings_model.dart';
import 'package:hive_ce/hive.dart';

class CalendarDbHelper {
  late Box<List<String>> _calendarYearBox;
  final _calendarYearKey = 'calendar_year_key';

  Future<void> initDatabase() async {
    try {
      Hive.registerAdapter(TimingsAdapter());
      Hive.registerAdapter(MetaAdapter());
      Hive.registerAdapter(DateAdapter());
      Hive.registerAdapter(HijriAdapter());
      Hive.registerAdapter(GregorianAdapter());
      Hive.registerAdapter(DailyPrayerAdapter());
      Hive.registerAdapter(CalendarModelAdapter());
      _calendarYearBox = await Hive.openBox(_calendarYearKey);
      log('Calendar Local DB Initialization Finished');
    } catch (e) {
      log('Error in registering adaptors');
    }
  }

  Future<void> saveCalendar({
    required String year,
    required CalendarModel calendar,
  }) async {
    log('Called Save Calendar Before DB Initialization');
    final key = 'calendar_$year';

    try {
      Box calendarBox = await Hive.openBox(key);
      await calendarBox.put(key, calendar);

      if (_calendarYearBox.isOpen) {
        final data = _calendarYearBox.get(_calendarYearKey) ?? [];
        if (data.isNotEmpty) {
          data.add(year);
          await _calendarYearBox.put(_calendarYearKey, data);
        } else {
          await _calendarYearBox.put(_calendarYearKey, [year]);
        }
      }
    } catch (e) {
      log('Error in saving calendar to db: $e');
    }
  }

  Future<CalendarModel?> fetchCalendar({required String year}) async {
    final key = 'calendar_$year';

    try {
      Box calendarBox = await Hive.openBox(key);
      if (calendarBox.isOpen && calendarBox.isNotEmpty) {
        final data = calendarBox.get(key);
        return data as CalendarModel;
      }
    } catch (e) {
      log('Error in retrieving from db: $e');
    }
    return null;
  }

  List<String> fetchAllSavedYears() {
    if (_calendarYearBox.isOpen && _calendarYearBox.isNotEmpty) {
      return _calendarYearBox.get(_calendarYearKey) ?? [];
    }
    return [];
  }
}
