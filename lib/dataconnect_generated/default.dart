library loyal_app;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_user.dart';

part 'create_business.dart';

part 'join_loyalty_program.dart';

part 'add_stamp.dart';

part 'redeem_reward.dart';

part 'get_user_by_id.dart';

part 'get_member_wallet.dart';

part 'get_business_dashboard.dart';







class DefaultConnector {
  
  
  CreateUserVariablesBuilder createUser ({required String id, required String email, required String role, }) {
    return CreateUserVariablesBuilder(dataConnect, id: id,email: email,role: role,);
  }
  
  
  CreateBusinessVariablesBuilder createBusiness ({required String ownerId, required String shopName, required String rewardTitle, required String ruleText, required int maxStamps, required String themeColorHex, required String iconName, }) {
    return CreateBusinessVariablesBuilder(dataConnect, ownerId: ownerId,shopName: shopName,rewardTitle: rewardTitle,ruleText: ruleText,maxStamps: maxStamps,themeColorHex: themeColorHex,iconName: iconName,);
  }
  
  
  JoinLoyaltyProgramVariablesBuilder joinLoyaltyProgram ({required String userId, required String businessId, }) {
    return JoinLoyaltyProgramVariablesBuilder(dataConnect, userId: userId,businessId: businessId,);
  }
  
  
  AddStampVariablesBuilder addStamp ({required String cardId, required int newStamps, }) {
    return AddStampVariablesBuilder(dataConnect, cardId: cardId,newStamps: newStamps,);
  }
  
  
  RedeemRewardVariablesBuilder redeemReward ({required String cardId, }) {
    return RedeemRewardVariablesBuilder(dataConnect, cardId: cardId,);
  }
  
  
  GetUserByIdVariablesBuilder getUserById ({required String id, }) {
    return GetUserByIdVariablesBuilder(dataConnect, id: id,);
  }
  
  
  GetMemberWalletVariablesBuilder getMemberWallet ({required String userId, }) {
    return GetMemberWalletVariablesBuilder(dataConnect, userId: userId,);
  }
  
  
  GetBusinessDashboardVariablesBuilder getBusinessDashboard ({required String ownerId, }) {
    return GetBusinessDashboardVariablesBuilder(dataConnect, ownerId: ownerId,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'default',
    'loyal-app',
  );

  DefaultConnector({required this.dataConnect});
  static DefaultConnector get instance {
    
    return DefaultConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
