import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  //model or dataclass
  static const String collectionName = 'Events';
  String id;
  String image;
  String title;
  String description;
  String eventName;
  DateTime dateTime;
  String time;
  bool isFavorite;
  double lat;
  double long;

  //constructor
  Event({
    this.id = '',
    required this.image,
    required this.title,
    required this.description,
    required this.eventName,
    required this.dateTime,
    required this.time,
    this.isFavorite = false,
    this.lat = 0.0,
    this.long = 0.0,
  });

  //todo json to object
  Event.fromFirebase(Map<String, dynamic> data)
    : this(
        id: data['id'],
        image: data['image'],
        title: data['title'],
        description: data['description'],
        eventName: data['eventName'],
        dateTime: DateTime.fromMillisecondsSinceEpoch(data['dateTime']),
        time: data['time'],
        isFavorite: data['isFavorite'],
        lat: (data['lat'] ?? 0).toDouble(),
        long: (data['long'] ?? 0).toDouble(),
      );

  //todo object to json
  Map<String, dynamic> toFirebase() {
    return {
      //key : value
      'id': id,
      'image': image,
      'title': title,
      'description': description,
      'eventName': eventName,
      'dateTime': dateTime.millisecondsSinceEpoch,
      'time': time,
      'isFavorite': isFavorite,
      'lat': lat,
      'long': long,
    };
  }
}
