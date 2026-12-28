part of 'default.dart';

class RedeemRewardVariablesBuilder {
  String cardId;

  final FirebaseDataConnect _dataConnect;
  RedeemRewardVariablesBuilder(this._dataConnect, {required  this.cardId,});
  Deserializer<RedeemRewardData> dataDeserializer = (dynamic json)  => RedeemRewardData.fromJson(jsonDecode(json));
  Serializer<RedeemRewardVariables> varsSerializer = (RedeemRewardVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<RedeemRewardData, RedeemRewardVariables>> execute() {
    return ref().execute();
  }

  MutationRef<RedeemRewardData, RedeemRewardVariables> ref() {
    RedeemRewardVariables vars= RedeemRewardVariables(cardId: cardId,);
    return _dataConnect.mutation("RedeemReward", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class RedeemRewardStampCardUpdate {
  final String id;
  RedeemRewardStampCardUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RedeemRewardStampCardUpdate otherTyped = other as RedeemRewardStampCardUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RedeemRewardStampCardUpdate({
    required this.id,
  });
}

@immutable
class RedeemRewardData {
  final RedeemRewardStampCardUpdate? stampCard_update;
  RedeemRewardData.fromJson(dynamic json):
  
  stampCard_update = json['stampCard_update'] == null ? null : RedeemRewardStampCardUpdate.fromJson(json['stampCard_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RedeemRewardData otherTyped = other as RedeemRewardData;
    return stampCard_update == otherTyped.stampCard_update;
    
  }
  @override
  int get hashCode => stampCard_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (stampCard_update != null) {
      json['stampCard_update'] = stampCard_update!.toJson();
    }
    return json;
  }

  RedeemRewardData({
    this.stampCard_update,
  });
}

@immutable
class RedeemRewardVariables {
  final String cardId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  RedeemRewardVariables.fromJson(Map<String, dynamic> json):
  
  cardId = nativeFromJson<String>(json['cardId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RedeemRewardVariables otherTyped = other as RedeemRewardVariables;
    return cardId == otherTyped.cardId;
    
  }
  @override
  int get hashCode => cardId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['cardId'] = nativeToJson<String>(cardId);
    return json;
  }

  RedeemRewardVariables({
    required this.cardId,
  });
}

