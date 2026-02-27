part of 'generated.dart';

class ListPublicEventsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListPublicEventsVariablesBuilder(this._dataConnect, );
  Deserializer<ListPublicEventsData> dataDeserializer = (dynamic json)  => ListPublicEventsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListPublicEventsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListPublicEventsData, void> ref() {
    
    return _dataConnect.query("ListPublicEvents", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListPublicEventsEvents {
  final String id;
  final String name;
  final DateTime date;
  final String time;
  final String location;
  final String? description;
  final String? imageUrl;
  ListPublicEventsEvents.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  date = nativeFromJson<DateTime>(json['date']),
  time = nativeFromJson<String>(json['time']),
  location = nativeFromJson<String>(json['location']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  imageUrl = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicEventsEvents otherTyped = other as ListPublicEventsEvents;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    date == otherTyped.date && 
    time == otherTyped.time && 
    location == otherTyped.location && 
    description == otherTyped.description && 
    imageUrl == otherTyped.imageUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, date.hashCode, time.hashCode, location.hashCode, description.hashCode, imageUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['date'] = nativeToJson<DateTime>(date);
    json['time'] = nativeToJson<String>(time);
    json['location'] = nativeToJson<String>(location);
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    if (imageUrl != null) {
      json['imageUrl'] = nativeToJson<String?>(imageUrl);
    }
    return json;
  }

  ListPublicEventsEvents({
    required this.id,
    required this.name,
    required this.date,
    required this.time,
    required this.location,
    this.description,
    this.imageUrl,
  });
}

@immutable
class ListPublicEventsData {
  final List<ListPublicEventsEvents> events;
  ListPublicEventsData.fromJson(dynamic json):
  
  events = (json['events'] as List<dynamic>)
        .map((e) => ListPublicEventsEvents.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicEventsData otherTyped = other as ListPublicEventsData;
    return events == otherTyped.events;
    
  }
  @override
  int get hashCode => events.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['events'] = events.map((e) => e.toJson()).toList();
    return json;
  }

  ListPublicEventsData({
    required this.events,
  });
}

