part of 'generated.dart';

class CreateCommunityVariablesBuilder {
  String name;
  String description;
  Optional<String> _imageUrl = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  CreateCommunityVariablesBuilder imageUrl(String? t) {
   _imageUrl.value = t;
   return this;
  }

  CreateCommunityVariablesBuilder(this._dataConnect, {required  this.name,required  this.description,});
  Deserializer<CreateCommunityData> dataDeserializer = (dynamic json)  => CreateCommunityData.fromJson(jsonDecode(json));
  Serializer<CreateCommunityVariables> varsSerializer = (CreateCommunityVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateCommunityData, CreateCommunityVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateCommunityData, CreateCommunityVariables> ref() {
    CreateCommunityVariables vars= CreateCommunityVariables(name: name,description: description,imageUrl: _imageUrl,);
    return _dataConnect.mutation("CreateCommunity", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateCommunityCommunityInsert {
  final String id;
  CreateCommunityCommunityInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommunityCommunityInsert otherTyped = other as CreateCommunityCommunityInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateCommunityCommunityInsert({
    required this.id,
  });
}

@immutable
class CreateCommunityData {
  final CreateCommunityCommunityInsert community_insert;
  CreateCommunityData.fromJson(dynamic json):
  
  community_insert = CreateCommunityCommunityInsert.fromJson(json['community_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommunityData otherTyped = other as CreateCommunityData;
    return community_insert == otherTyped.community_insert;
    
  }
  @override
  int get hashCode => community_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['community_insert'] = community_insert.toJson();
    return json;
  }

  CreateCommunityData({
    required this.community_insert,
  });
}

@immutable
class CreateCommunityVariables {
  final String name;
  final String description;
  late final Optional<String>imageUrl;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateCommunityVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']),
  description = nativeFromJson<String>(json['description']) {
  
  
  
  
    imageUrl = Optional.optional(nativeFromJson, nativeToJson);
    imageUrl.value = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommunityVariables otherTyped = other as CreateCommunityVariables;
    return name == otherTyped.name && 
    description == otherTyped.description && 
    imageUrl == otherTyped.imageUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([name.hashCode, description.hashCode, imageUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    json['description'] = nativeToJson<String>(description);
    if(imageUrl.state == OptionalState.set) {
      json['imageUrl'] = imageUrl.toJson();
    }
    return json;
  }

  CreateCommunityVariables({
    required this.name,
    required this.description,
    required this.imageUrl,
  });
}

