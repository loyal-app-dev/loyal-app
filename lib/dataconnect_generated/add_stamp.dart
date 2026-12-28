part of 'default.dart';

class AddStampVariablesBuilder {
  String cardId;
  int newStamps;

  final FirebaseDataConnect _dataConnect;
  AddStampVariablesBuilder(this._dataConnect, {required  this.cardId,required  this.newStamps,});
  Deserializer<AddStampData> dataDeserializer = (dynamic json)  => AddStampData.fromJson(jsonDecode(json));
  Serializer<AddStampVariables> varsSerializer = (AddStampVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AddStampData, AddStampVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AddStampData, AddStampVariables> ref() {
    AddStampVariables vars= AddStampVariables(cardId: cardId,newStamps: newStamps,);
    return _dataConnect.mutation("AddStamp", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AddStampStampCardUpdate {
  final String id;
  AddStampStampCardUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddStampStampCardUpdate otherTyped = other as AddStampStampCardUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AddStampStampCardUpdate({
    required this.id,
  });
}

@immutable
class AddStampData {
  final AddStampStampCardUpdate? stampCard_update;
  AddStampData.fromJson(dynamic json):
  
  stampCard_update = json['stampCard_update'] == null ? null : AddStampStampCardUpdate.fromJson(json['stampCard_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddStampData otherTyped = other as AddStampData;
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

  AddStampData({
    this.stampCard_update,
  });
}

@immutable
class AddStampVariables {
  final String cardId;
  final int newStamps;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AddStampVariables.fromJson(Map<String, dynamic> json):
  
  cardId = nativeFromJson<String>(json['cardId']),
  newStamps = nativeFromJson<int>(json['newStamps']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddStampVariables otherTyped = other as AddStampVariables;
    return cardId == otherTyped.cardId && 
    newStamps == otherTyped.newStamps;
    
  }
  @override
  int get hashCode => Object.hashAll([cardId.hashCode, newStamps.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['cardId'] = nativeToJson<String>(cardId);
    json['newStamps'] = nativeToJson<int>(newStamps);
    return json;
  }

  AddStampVariables({
    required this.cardId,
    required this.newStamps,
  });
}

