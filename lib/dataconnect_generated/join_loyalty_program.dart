part of 'default.dart';

class JoinLoyaltyProgramVariablesBuilder {
  String userId;
  String businessId;

  final FirebaseDataConnect _dataConnect;
  JoinLoyaltyProgramVariablesBuilder(this._dataConnect, {required  this.userId,required  this.businessId,});
  Deserializer<JoinLoyaltyProgramData> dataDeserializer = (dynamic json)  => JoinLoyaltyProgramData.fromJson(jsonDecode(json));
  Serializer<JoinLoyaltyProgramVariables> varsSerializer = (JoinLoyaltyProgramVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<JoinLoyaltyProgramData, JoinLoyaltyProgramVariables>> execute() {
    return ref().execute();
  }

  MutationRef<JoinLoyaltyProgramData, JoinLoyaltyProgramVariables> ref() {
    JoinLoyaltyProgramVariables vars= JoinLoyaltyProgramVariables(userId: userId,businessId: businessId,);
    return _dataConnect.mutation("JoinLoyaltyProgram", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class JoinLoyaltyProgramStampCardInsert {
  final String id;
  JoinLoyaltyProgramStampCardInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinLoyaltyProgramStampCardInsert otherTyped = other as JoinLoyaltyProgramStampCardInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  JoinLoyaltyProgramStampCardInsert({
    required this.id,
  });
}

@immutable
class JoinLoyaltyProgramData {
  final JoinLoyaltyProgramStampCardInsert stampCard_insert;
  JoinLoyaltyProgramData.fromJson(dynamic json):
  
  stampCard_insert = JoinLoyaltyProgramStampCardInsert.fromJson(json['stampCard_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinLoyaltyProgramData otherTyped = other as JoinLoyaltyProgramData;
    return stampCard_insert == otherTyped.stampCard_insert;
    
  }
  @override
  int get hashCode => stampCard_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['stampCard_insert'] = stampCard_insert.toJson();
    return json;
  }

  JoinLoyaltyProgramData({
    required this.stampCard_insert,
  });
}

@immutable
class JoinLoyaltyProgramVariables {
  final String userId;
  final String businessId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  JoinLoyaltyProgramVariables.fromJson(Map<String, dynamic> json):
  
  userId = nativeFromJson<String>(json['userId']),
  businessId = nativeFromJson<String>(json['businessId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinLoyaltyProgramVariables otherTyped = other as JoinLoyaltyProgramVariables;
    return userId == otherTyped.userId && 
    businessId == otherTyped.businessId;
    
  }
  @override
  int get hashCode => Object.hashAll([userId.hashCode, businessId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userId'] = nativeToJson<String>(userId);
    json['businessId'] = nativeToJson<String>(businessId);
    return json;
  }

  JoinLoyaltyProgramVariables({
    required this.userId,
    required this.businessId,
  });
}

