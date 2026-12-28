part of 'default.dart';

class GetMemberWalletVariablesBuilder {
  String userId;

  final FirebaseDataConnect _dataConnect;
  GetMemberWalletVariablesBuilder(this._dataConnect, {required  this.userId,});
  Deserializer<GetMemberWalletData> dataDeserializer = (dynamic json)  => GetMemberWalletData.fromJson(jsonDecode(json));
  Serializer<GetMemberWalletVariables> varsSerializer = (GetMemberWalletVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetMemberWalletData, GetMemberWalletVariables>> execute() {
    return ref().execute();
  }

  QueryRef<GetMemberWalletData, GetMemberWalletVariables> ref() {
    GetMemberWalletVariables vars= GetMemberWalletVariables(userId: userId,);
    return _dataConnect.query("GetMemberWallet", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetMemberWalletStampCards {
  final String id;
  final int currentStamps;
  final DateTime? expiresDate;
  final GetMemberWalletStampCardsBusiness business;
  GetMemberWalletStampCards.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  currentStamps = nativeFromJson<int>(json['currentStamps']),
  expiresDate = json['expiresDate'] == null ? null : nativeFromJson<DateTime>(json['expiresDate']),
  business = GetMemberWalletStampCardsBusiness.fromJson(json['business']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMemberWalletStampCards otherTyped = other as GetMemberWalletStampCards;
    return id == otherTyped.id && 
    currentStamps == otherTyped.currentStamps && 
    expiresDate == otherTyped.expiresDate && 
    business == otherTyped.business;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, currentStamps.hashCode, expiresDate.hashCode, business.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['currentStamps'] = nativeToJson<int>(currentStamps);
    if (expiresDate != null) {
      json['expiresDate'] = nativeToJson<DateTime?>(expiresDate);
    }
    json['business'] = business.toJson();
    return json;
  }

  GetMemberWalletStampCards({
    required this.id,
    required this.currentStamps,
    this.expiresDate,
    required this.business,
  });
}

@immutable
class GetMemberWalletStampCardsBusiness {
  final String id;
  final String shopName;
  final String rewardTitle;
  final String ruleText;
  final int maxStamps;
  final String themeColorHex;
  final String iconName;
  GetMemberWalletStampCardsBusiness.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  shopName = nativeFromJson<String>(json['shopName']),
  rewardTitle = nativeFromJson<String>(json['rewardTitle']),
  ruleText = nativeFromJson<String>(json['ruleText']),
  maxStamps = nativeFromJson<int>(json['maxStamps']),
  themeColorHex = nativeFromJson<String>(json['themeColorHex']),
  iconName = nativeFromJson<String>(json['iconName']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMemberWalletStampCardsBusiness otherTyped = other as GetMemberWalletStampCardsBusiness;
    return id == otherTyped.id && 
    shopName == otherTyped.shopName && 
    rewardTitle == otherTyped.rewardTitle && 
    ruleText == otherTyped.ruleText && 
    maxStamps == otherTyped.maxStamps && 
    themeColorHex == otherTyped.themeColorHex && 
    iconName == otherTyped.iconName;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, shopName.hashCode, rewardTitle.hashCode, ruleText.hashCode, maxStamps.hashCode, themeColorHex.hashCode, iconName.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['shopName'] = nativeToJson<String>(shopName);
    json['rewardTitle'] = nativeToJson<String>(rewardTitle);
    json['ruleText'] = nativeToJson<String>(ruleText);
    json['maxStamps'] = nativeToJson<int>(maxStamps);
    json['themeColorHex'] = nativeToJson<String>(themeColorHex);
    json['iconName'] = nativeToJson<String>(iconName);
    return json;
  }

  GetMemberWalletStampCardsBusiness({
    required this.id,
    required this.shopName,
    required this.rewardTitle,
    required this.ruleText,
    required this.maxStamps,
    required this.themeColorHex,
    required this.iconName,
  });
}

@immutable
class GetMemberWalletData {
  final List<GetMemberWalletStampCards> stampCards;
  GetMemberWalletData.fromJson(dynamic json):
  
  stampCards = (json['stampCards'] as List<dynamic>)
        .map((e) => GetMemberWalletStampCards.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMemberWalletData otherTyped = other as GetMemberWalletData;
    return stampCards == otherTyped.stampCards;
    
  }
  @override
  int get hashCode => stampCards.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['stampCards'] = stampCards.map((e) => e.toJson()).toList();
    return json;
  }

  GetMemberWalletData({
    required this.stampCards,
  });
}

@immutable
class GetMemberWalletVariables {
  final String userId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetMemberWalletVariables.fromJson(Map<String, dynamic> json):
  
  userId = nativeFromJson<String>(json['userId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMemberWalletVariables otherTyped = other as GetMemberWalletVariables;
    return userId == otherTyped.userId;
    
  }
  @override
  int get hashCode => userId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userId'] = nativeToJson<String>(userId);
    return json;
  }

  GetMemberWalletVariables({
    required this.userId,
  });
}

