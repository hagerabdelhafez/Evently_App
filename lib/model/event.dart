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
    };
  }
}
