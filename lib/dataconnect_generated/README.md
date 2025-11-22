# dataconnect_generated SDK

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
ExampleConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### ListMyProjects
#### Required Arguments
```dart
// No required arguments
ExampleConnector.instance.listMyProjects().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListMyProjectsData, void>`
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

final result = await ExampleConnector.instance.listMyProjects();
ListMyProjectsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = ExampleConnector.instance.listMyProjects().ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### CreateProject
#### Required Arguments
```dart
String name = ...;
ExampleConnector.instance.createProject(
  name: name,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateProject, we created `CreateProjectBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateProjectVariablesBuilder {
  ...
   CreateProjectVariablesBuilder description(String? t) {
   _description.value = t;
   return this;
  }
  CreateProjectVariablesBuilder dueDate(Timestamp? t) {
   _dueDate.value = t;
   return this;
  }

  ...
}
ExampleConnector.instance.createProject(
  name: name,
)
.description(description)
.dueDate(dueDate)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateProjectData, CreateProjectVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.createProject(
  name: name,
);
CreateProjectData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;

final ref = ExampleConnector.instance.createProject(
  name: name,
).ref();
ref.execute();
```


### AddTaskToProject
#### Required Arguments
```dart
String projectId = ...;
String title = ...;
String status = ...;
ExampleConnector.instance.addTaskToProject(
  projectId: projectId,
  title: title,
  status: status,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddTaskToProject, we created `AddTaskToProjectBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddTaskToProjectVariablesBuilder {
  ...
   AddTaskToProjectVariablesBuilder description(String? t) {
   _description.value = t;
   return this;
  }
  AddTaskToProjectVariablesBuilder dueDate(Timestamp? t) {
   _dueDate.value = t;
   return this;
  }
  AddTaskToProjectVariablesBuilder priority(String? t) {
   _priority.value = t;
   return this;
  }

  ...
}
ExampleConnector.instance.addTaskToProject(
  projectId: projectId,
  title: title,
  status: status,
)
.description(description)
.dueDate(dueDate)
.priority(priority)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddTaskToProjectData, AddTaskToProjectVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.addTaskToProject(
  projectId: projectId,
  title: title,
  status: status,
);
AddTaskToProjectData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String projectId = ...;
String title = ...;
String status = ...;

final ref = ExampleConnector.instance.addTaskToProject(
  projectId: projectId,
  title: title,
  status: status,
).ref();
ref.execute();
```


### UpdateTaskStatus
#### Required Arguments
```dart
String id = ...;
String status = ...;
ExampleConnector.instance.updateTaskStatus(
  id: id,
  status: status,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UpdateTaskStatusData, UpdateTaskStatusVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.updateTaskStatus(
  id: id,
  status: status,
);
UpdateTaskStatusData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String status = ...;

final ref = ExampleConnector.instance.updateTaskStatus(
  id: id,
  status: status,
).ref();
ref.execute();
```

