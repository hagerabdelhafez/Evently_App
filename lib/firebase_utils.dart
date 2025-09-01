import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_planning_app/model/event_data.dart';

class FirebaseUtils {
  static CollectionReference<Event> getEventCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore:
              (snapshot, options) => Event.fromFirebase(snapshot.data()!),
          toFirestore: (event, options) => event.toFirebase(),
        );
  }

  // add event
  static Future<void> addEventToFireStore(Event event) {
    var eventsCollection = getEventCollection();
    DocumentReference<Event> docRef = eventsCollection.doc(); // auto id
    event.id = docRef.id;
    return docRef.set(event);
  }

  // update event
  static Future<void> updateEventInFireStore(Event event) {
    var eventsCollection = getEventCollection();
    DocumentReference<Event> docRef = eventsCollection.doc(event.id);
    return docRef.update(event.toFirebase());
  }

  // delete event
  static Future<void> deleteEventFromFireStore(Event event) {
    var eventsCollection = getEventCollection();
    DocumentReference<Event> docRef = eventsCollection.doc(event.id);
    return docRef.delete();
  }
}
