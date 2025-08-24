import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../firebase_utils.dart';
import '../model/event.dart';

class EventListProvider extends ChangeNotifier {
  List<Event> eventList = [];
  List<Event> filterEventList = [];
  List<String> eventsNameList = [];
  int selectIndex = 0;

  List<String> getEventNameList(BuildContext context) {
    return eventsNameList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.bookClub,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
      "All",
      "Sport",
      "Birthday",
      "Meeting",
      "Gaming",
      "Workshop",
      "Book Club",
      "Exhibition",
      "Holiday",
      "Eating",
    ];
  }

  //todo get all events
  void getAllEvents() async {
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventCollection().get();
    //different lists
    eventList =
        querySnapshot.docs.map((doc) {
          return doc.data();
        }).toList();
    filterEventList = eventList;
    notifyListeners();
  }

  //todo get filter events =>eventName

  void getFilterEventsFromFirebase() async {
    var querySnapshot =
        await FirebaseUtils.getEventCollection()
            .where('Event_name', isEqualTo: eventsNameList[selectIndex])
            .get();

    filterEventList = querySnapshot.docs.map((doc) => doc.data()).toList();

    notifyListeners();
  }

  void changeSelectedIndex(int newSelectedIndex) {
    selectIndex = newSelectedIndex;
    selectIndex == 0 ? getAllEvents() : getFilterEventsFromFirebase();
  }
}
