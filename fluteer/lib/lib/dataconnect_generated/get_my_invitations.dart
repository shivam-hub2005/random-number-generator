part of 'generated.dart';

class GetMyInvitationsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMyInvitationsVariablesBuilder(this._dataConnect, );
  Deserializer<GetMyInvitationsData> dataDeserializer = (dynamic json)  => GetMyInvitationsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMyInvitationsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<GetMyInvitationsData, void> ref() {
    
    return _dataConnect.query("GetMyInvitations", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMyInvitationsInvitations {
  final String id;
  final GetMyInvitationsInvitationsEvent event;
  final String status;
  final Timestamp? respondedAt;
  GetMyInvitationsInvitations.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  event = GetMyInvitationsInvitationsEvent.fromJson(json['event']),
  status = nativeFromJson<String>(json['status']),
  respondedAt = json['respondedAt'] == null ? null : Timestamp.fromJson(json['respondedAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyInvitationsInvitations otherTyped = other as GetMyInvitationsInvitations;
    return id == otherTyped.id && 
    event == otherTyped.event && 
    status == otherTyped.status && 
    respondedAt == otherTyped.respondedAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, event.hashCode, status.hashCode, respondedAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['event'] = event.toJson();
    json['status'] = nativeToJson<String>(status);
    if (respondedAt != null) {
      json['respondedAt'] = respondedAt!.toJson();
    }
    return json;
  }

  GetMyInvitationsInvitations({
    required this.id,
    required this.event,
    required this.status,
    this.respondedAt,
  });
}

@immutable
class GetMyInvitationsInvitationsEvent {
  final String id;
  final String name;
  final DateTime date;
  final String time;
  final String location;
  GetMyInvitationsInvitationsEvent.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  date = nativeFromJson<DateTime>(json['date']),
  time = nativeFromJson<String>(json['time']),
  location = nativeFromJson<String>(json['location']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyInvitationsInvitationsEvent otherTyped = other as GetMyInvitationsInvitationsEvent;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    date == otherTyped.date && 
    time == otherTyped.time && 
    location == otherTyped.location;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, date.hashCode, time.hashCode, location.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['date'] = nativeToJson<DateTime>(date);
    json['time'] = nativeToJson<String>(time);
    json['location'] = nativeToJson<String>(location);
    return json;
  }

  GetMyInvitationsInvitationsEvent({
    required this.id,
    required this.name,
    required this.date,
    required this.time,
    required this.location,
  });
}

@immutable
class GetMyInvitationsData {
  final List<GetMyInvitationsInvitations> invitations;
  GetMyInvitationsData.fromJson(dynamic json):
  
  invitations = (json['invitations'] as List<dynamic>)
        .map((e) => GetMyInvitationsInvitations.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyInvitationsData otherTyped = other as GetMyInvitationsData;
    return invitations == otherTyped.invitations;
    
  }
  @override
  int get hashCode => invitations.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['invitations'] = invitations.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyInvitationsData({
    required this.invitations,
  });
}

