import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_planning_app/model/event.dart';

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

  //add fun add event in firebase
  static Future<void> addEventToFireStore(Event event) {
    var eventsCollection = getEventCollection();
    DocumentReference<Event> docRef = eventsCollection.doc(); //collection
    event.id = docRef.id; //auto id
    return docRef.set(event);
  }
}
