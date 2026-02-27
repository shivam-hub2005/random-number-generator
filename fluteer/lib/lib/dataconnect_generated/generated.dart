library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_community.dart';

part 'list_public_events.dart';

part 'join_community.dart';

part 'get_my_invitations.dart';







class ExampleConnector {
  
  
  CreateCommunityVariablesBuilder createCommunity ({required String name, required String description, }) {
    return CreateCommunityVariablesBuilder(dataConnect, name: name,description: description,);
  }
  
  
  ListPublicEventsVariablesBuilder listPublicEvents () {
    return ListPublicEventsVariablesBuilder(dataConnect, );
  }
  
  
  JoinCommunityVariablesBuilder joinCommunity ({required String communityId, }) {
    return JoinCommunityVariablesBuilder(dataConnect, communityId: communityId,);
  }
  
  
  GetMyInvitationsVariablesBuilder getMyInvitations () {
    return GetMyInvitationsVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'example',
    'randomnumbergenerator',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
