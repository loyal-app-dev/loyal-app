part of 'default.dart';

class GetBusinessDashboardVariablesBuilder {
  String ownerId;

  final FirebaseDataConnect _dataConnect;
  GetBusinessDashboardVariablesBuilder(this._dataConnect, {required  this.ownerId,});
  Deserializer<GetBusinessDashboardData> dataDeserializer = (dynamic json)  => GetBusinessDashboardData.fromJson(jsonDecode(json));
  Serializer<GetBusinessDashboardVariables> varsSerializer = (GetBusinessDashboardVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetBusinessDashboardData, GetBusinessDashboardVariables>> execute() {
    return ref().execute();
  }

  QueryRef<GetBusinessDashboardData, GetBusinessDashboardVariables> ref() {
    GetBusinessDashboardVariables vars= GetBusinessDashboardVariables(ownerId: ownerId,);
    return _dataConnect.query("GetBusinessDashboard", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetBusinessDashboardBusinesses {
  final String id;
  final String shopName;
  final String rewardTitle;
  final int maxStamps;
  final List<GetBusinessDashboardBusinessesStampCardsOnBusiness> stampCards_on_business;
  GetBusinessDashboardBusinesses.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  shopName = nativeFromJson<String>(json['shopName']),
  rewardTitle = nativeFromJson<String>(json['rewardTitle']),
  maxStamps = nativeFromJson<int>(json['maxStamps']),
  stampCards_on_business = (json['stampCards_on_business'] as List<dynamic>)
        .map((e) => GetBusinessDashboardBusinessesStampCardsOnBusiness.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBusinessDashboardBusinesses otherTyped = other as GetBusinessDashboardBusinesses;
    return id == otherTyped.id && 
    shopName == otherTyped.shopName && 
    rewardTitle == otherTyped.rewardTitle && 
    maxStamps == otherTyped.maxStamps && 
    stampCards_on_business == otherTyped.stampCards_on_business;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, shopName.hashCode, rewardTitle.hashCode, maxStamps.hashCode, stampCards_on_business.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['shopName'] = nativeToJson<String>(shopName);
    json['rewardTitle'] = nativeToJson<String>(rewardTitle);
    json['maxStamps'] = nativeToJson<int>(maxStamps);
    json['stampCards_on_business'] = stampCards_on_business.map((e) => e.toJson()).toList();
    return json;
  }

  GetBusinessDashboardBusinesses({
    required this.id,
    required this.shopName,
    required this.rewardTitle,
    required this.maxStamps,
    required this.stampCards_on_business,
  });
}

@immutable
class GetBusinessDashboardBusinessesStampCardsOnBusiness {
  final String id;
  final int currentStamps;
  final GetBusinessDashboardBusinessesStampCardsOnBusinessUser user;
  GetBusinessDashboardBusinessesStampCardsOnBusiness.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  currentStamps = nativeFromJson<int>(json['currentStamps']),
  user = GetBusinessDashboardBusinessesStampCardsOnBusinessUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBusinessDashboardBusinessesStampCardsOnBusiness otherTyped = other as GetBusinessDashboardBusinessesStampCardsOnBusiness;
    return id == otherTyped.id && 
    currentStamps == otherTyped.currentStamps && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, currentStamps.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['currentStamps'] = nativeToJson<int>(currentStamps);
    json['user'] = user.toJson();
    return json;
  }

  GetBusinessDashboardBusinessesStampCardsOnBusiness({
    required this.id,
    required this.currentStamps,
    required this.user,
  });
}

@immutable
class GetBusinessDashboardBusinessesStampCardsOnBusinessUser {
  final String id;
  final String email;
  GetBusinessDashboardBusinessesStampCardsOnBusinessUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  email = nativeFromJson<String>(json['email']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBusinessDashboardBusinessesStampCardsOnBusinessUser otherTyped = other as GetBusinessDashboardBusinessesStampCardsOnBusinessUser;
    return id == otherTyped.id && 
    email == otherTyped.email;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, email.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['email'] = nativeToJson<String>(email);
    return json;
  }

  GetBusinessDashboardBusinessesStampCardsOnBusinessUser({
    required this.id,
    required this.email,
  });
}

@immutable
class GetBusinessDashboardData {
  final List<GetBusinessDashboardBusinesses> businesses;
  GetBusinessDashboardData.fromJson(dynamic json):
  
  businesses = (json['businesses'] as List<dynamic>)
        .map((e) => GetBusinessDashboardBusinesses.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBusinessDashboardData otherTyped = other as GetBusinessDashboardData;
    return businesses == otherTyped.businesses;
    
  }
  @override
  int get hashCode => businesses.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['businesses'] = businesses.map((e) => e.toJson()).toList();
    return json;
  }

  GetBusinessDashboardData({
    required this.businesses,
  });
}

@immutable
class GetBusinessDashboardVariables {
  final String ownerId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetBusinessDashboardVariables.fromJson(Map<String, dynamic> json):
  
  ownerId = nativeFromJson<String>(json['ownerId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetBusinessDashboardVariables otherTyped = other as GetBusinessDashboardVariables;
    return ownerId == otherTyped.ownerId;
    
  }
  @override
  int get hashCode => ownerId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['ownerId'] = nativeToJson<String>(ownerId);
    return json;
  }

  GetBusinessDashboardVariables({
    required this.ownerId,
  });
}

