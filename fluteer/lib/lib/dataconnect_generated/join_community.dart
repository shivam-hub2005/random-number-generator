part of 'generated.dart';

class JoinCommunityVariablesBuilder {
  String communityId;

  final FirebaseDataConnect _dataConnect;
  JoinCommunityVariablesBuilder(this._dataConnect, {required  this.communityId,});
  Deserializer<JoinCommunityData> dataDeserializer = (dynamic json)  => JoinCommunityData.fromJson(jsonDecode(json));
  Serializer<JoinCommunityVariables> varsSerializer = (JoinCommunityVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<JoinCommunityData, JoinCommunityVariables>> execute() {
    return ref().execute();
  }

  MutationRef<JoinCommunityData, JoinCommunityVariables> ref() {
    JoinCommunityVariables vars= JoinCommunityVariables(communityId: communityId,);
    return _dataConnect.mutation("JoinCommunity", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class JoinCommunityCommunityMembershipInsert {
  final String userId;
  final String communityId;
  JoinCommunityCommunityMembershipInsert.fromJson(dynamic json):
  
  userId = nativeFromJson<String>(json['userId']),
  communityId = nativeFromJson<String>(json['communityId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinCommunityCommunityMembershipInsert otherTyped = other as JoinCommunityCommunityMembershipInsert;
    return userId == otherTyped.userId && 
    communityId == otherTyped.communityId;
    
  }
  @override
  int get hashCode => Object.hashAll([userId.hashCode, communityId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userId'] = nativeToJson<String>(userId);
    json['communityId'] = nativeToJson<String>(communityId);
    return json;
  }

  JoinCommunityCommunityMembershipInsert({
    required this.userId,
    required this.communityId,
  });
}

@immutable
class JoinCommunityData {
  final JoinCommunityCommunityMembershipInsert communityMembership_insert;
  JoinCommunityData.fromJson(dynamic json):
  
  communityMembership_insert = JoinCommunityCommunityMembershipInsert.fromJson(json['communityMembership_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinCommunityData otherTyped = other as JoinCommunityData;
    return communityMembership_insert == otherTyped.communityMembership_insert;
    
  }
  @override
  int get hashCode => communityMembership_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['communityMembership_insert'] = communityMembership_insert.toJson();
    return json;
  }

  JoinCommunityData({
    required this.communityMembership_insert,
  });
}

@immutable
class JoinCommunityVariables {
  final String communityId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  JoinCommunityVariables.fromJson(Map<String, dynamic> json):
  
  communityId = nativeFromJson<String>(json['communityId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinCommunityVariables otherTyped = other as JoinCommunityVariables;
    return communityId == otherTyped.communityId;
    
  }
  @override
  int get hashCode => communityId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['communityId'] = nativeToJson<String>(communityId);
    return json;
  }

  JoinCommunityVariables({
    required this.communityId,
  });
}

