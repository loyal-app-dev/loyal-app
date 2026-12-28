part of 'default.dart';

class CreateBusinessVariablesBuilder {
  String ownerId;
  String shopName;
  String rewardTitle;
  String ruleText;
  int maxStamps;
  String themeColorHex;
  String iconName;

  final FirebaseDataConnect _dataConnect;
  CreateBusinessVariablesBuilder(this._dataConnect, {required  this.ownerId,required  this.shopName,required  this.rewardTitle,required  this.ruleText,required  this.maxStamps,required  this.themeColorHex,required  this.iconName,});
  Deserializer<CreateBusinessData> dataDeserializer = (dynamic json)  => CreateBusinessData.fromJson(jsonDecode(json));
  Serializer<CreateBusinessVariables> varsSerializer = (CreateBusinessVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateBusinessData, CreateBusinessVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateBusinessData, CreateBusinessVariables> ref() {
    CreateBusinessVariables vars= CreateBusinessVariables(ownerId: ownerId,shopName: shopName,rewardTitle: rewardTitle,ruleText: ruleText,maxStamps: maxStamps,themeColorHex: themeColorHex,iconName: iconName,);
    return _dataConnect.mutation("CreateBusiness", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateBusinessBusinessInsert {
  final String id;
  CreateBusinessBusinessInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateBusinessBusinessInsert otherTyped = other as CreateBusinessBusinessInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateBusinessBusinessInsert({
    required this.id,
  });
}

@immutable
class CreateBusinessData {
  final CreateBusinessBusinessInsert business_insert;
  CreateBusinessData.fromJson(dynamic json):
  
  business_insert = CreateBusinessBusinessInsert.fromJson(json['business_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateBusinessData otherTyped = other as CreateBusinessData;
    return business_insert == otherTyped.business_insert;
    
  }
  @override
  int get hashCode => business_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['business_insert'] = business_insert.toJson();
    return json;
  }

  CreateBusinessData({
    required this.business_insert,
  });
}

@immutable
class CreateBusinessVariables {
  final String ownerId;
  final String shopName;
  final String rewardTitle;
  final String ruleText;
  final int maxStamps;
  final String themeColorHex;
  final String iconName;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateBusinessVariables.fromJson(Map<String, dynamic> json):
  
  ownerId = nativeFromJson<String>(json['ownerId']),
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

    final CreateBusinessVariables otherTyped = other as CreateBusinessVariables;
    return ownerId == otherTyped.ownerId && 
    shopName == otherTyped.shopName && 
    rewardTitle == otherTyped.rewardTitle && 
    ruleText == otherTyped.ruleText && 
    maxStamps == otherTyped.maxStamps && 
    themeColorHex == otherTyped.themeColorHex && 
    iconName == otherTyped.iconName;
    
  }
  @override
  int get hashCode => Object.hashAll([ownerId.hashCode, shopName.hashCode, rewardTitle.hashCode, ruleText.hashCode, maxStamps.hashCode, themeColorHex.hashCode, iconName.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['ownerId'] = nativeToJson<String>(ownerId);
    json['shopName'] = nativeToJson<String>(shopName);
    json['rewardTitle'] = nativeToJson<String>(rewardTitle);
    json['ruleText'] = nativeToJson<String>(ruleText);
    json['maxStamps'] = nativeToJson<int>(maxStamps);
    json['themeColorHex'] = nativeToJson<String>(themeColorHex);
    json['iconName'] = nativeToJson<String>(iconName);
    return json;
  }

  CreateBusinessVariables({
    required this.ownerId,
    required this.shopName,
    required this.rewardTitle,
    required this.ruleText,
    required this.maxStamps,
    required this.themeColorHex,
    required this.iconName,
  });
}

