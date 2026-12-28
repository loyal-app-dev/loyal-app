# loyal_app SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
DefaultConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### GetUserById
#### Required Arguments
```dart
String id = ...;
DefaultConnector.instance.getUserById(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetUserByIdData, GetUserByIdVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.getUserById(
  id: id,
);
GetUserByIdData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = DefaultConnector.instance.getUserById(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetMemberWallet
#### Required Arguments
```dart
String userId = ...;
DefaultConnector.instance.getMemberWallet(
  userId: userId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMemberWalletData, GetMemberWalletVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.getMemberWallet(
  userId: userId,
);
GetMemberWalletData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String userId = ...;

final ref = DefaultConnector.instance.getMemberWallet(
  userId: userId,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetBusinessDashboard
#### Required Arguments
```dart
String ownerId = ...;
DefaultConnector.instance.getBusinessDashboard(
  ownerId: ownerId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetBusinessDashboardData, GetBusinessDashboardVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.getBusinessDashboard(
  ownerId: ownerId,
);
GetBusinessDashboardData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String ownerId = ...;

final ref = DefaultConnector.instance.getBusinessDashboard(
  ownerId: ownerId,
).ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### CreateUser
#### Required Arguments
```dart
String id = ...;
String email = ...;
String role = ...;
DefaultConnector.instance.createUser(
  id: id,
  email: email,
  role: role,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CreateUserData, CreateUserVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.createUser(
  id: id,
  email: email,
  role: role,
);
CreateUserData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String email = ...;
String role = ...;

final ref = DefaultConnector.instance.createUser(
  id: id,
  email: email,
  role: role,
).ref();
ref.execute();
```


### CreateBusiness
#### Required Arguments
```dart
String ownerId = ...;
String shopName = ...;
String rewardTitle = ...;
String ruleText = ...;
int maxStamps = ...;
String themeColorHex = ...;
String iconName = ...;
DefaultConnector.instance.createBusiness(
  ownerId: ownerId,
  shopName: shopName,
  rewardTitle: rewardTitle,
  ruleText: ruleText,
  maxStamps: maxStamps,
  themeColorHex: themeColorHex,
  iconName: iconName,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CreateBusinessData, CreateBusinessVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.createBusiness(
  ownerId: ownerId,
  shopName: shopName,
  rewardTitle: rewardTitle,
  ruleText: ruleText,
  maxStamps: maxStamps,
  themeColorHex: themeColorHex,
  iconName: iconName,
);
CreateBusinessData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String ownerId = ...;
String shopName = ...;
String rewardTitle = ...;
String ruleText = ...;
int maxStamps = ...;
String themeColorHex = ...;
String iconName = ...;

final ref = DefaultConnector.instance.createBusiness(
  ownerId: ownerId,
  shopName: shopName,
  rewardTitle: rewardTitle,
  ruleText: ruleText,
  maxStamps: maxStamps,
  themeColorHex: themeColorHex,
  iconName: iconName,
).ref();
ref.execute();
```


### JoinLoyaltyProgram
#### Required Arguments
```dart
String userId = ...;
String businessId = ...;
DefaultConnector.instance.joinLoyaltyProgram(
  userId: userId,
  businessId: businessId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<JoinLoyaltyProgramData, JoinLoyaltyProgramVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.joinLoyaltyProgram(
  userId: userId,
  businessId: businessId,
);
JoinLoyaltyProgramData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String userId = ...;
String businessId = ...;

final ref = DefaultConnector.instance.joinLoyaltyProgram(
  userId: userId,
  businessId: businessId,
).ref();
ref.execute();
```


### AddStamp
#### Required Arguments
```dart
String cardId = ...;
int newStamps = ...;
DefaultConnector.instance.addStamp(
  cardId: cardId,
  newStamps: newStamps,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AddStampData, AddStampVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.addStamp(
  cardId: cardId,
  newStamps: newStamps,
);
AddStampData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String cardId = ...;
int newStamps = ...;

final ref = DefaultConnector.instance.addStamp(
  cardId: cardId,
  newStamps: newStamps,
).ref();
ref.execute();
```


### RedeemReward
#### Required Arguments
```dart
String cardId = ...;
DefaultConnector.instance.redeemReward(
  cardId: cardId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RedeemRewardData, RedeemRewardVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.redeemReward(
  cardId: cardId,
);
RedeemRewardData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String cardId = ...;

final ref = DefaultConnector.instance.redeemReward(
  cardId: cardId,
).ref();
ref.execute();
```

