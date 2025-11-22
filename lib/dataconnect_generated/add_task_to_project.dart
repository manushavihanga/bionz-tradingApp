part of 'generated.dart';

class AddTaskToProjectVariablesBuilder {
  String projectId;
  String title;
  Optional<String> _description = Optional.optional(nativeFromJson, nativeToJson);
  Optional<Timestamp> _dueDate = Optional.optional((json) => json['dueDate'] = Timestamp.fromJson(json['dueDate']), defaultSerializer);
  Optional<String> _priority = Optional.optional(nativeFromJson, nativeToJson);
  String status;

  final FirebaseDataConnect _dataConnect;  AddTaskToProjectVariablesBuilder description(String? t) {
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

  AddTaskToProjectVariablesBuilder(this._dataConnect, {required  this.projectId,required  this.title,required  this.status,});
  Deserializer<AddTaskToProjectData> dataDeserializer = (dynamic json)  => AddTaskToProjectData.fromJson(jsonDecode(json));
  Serializer<AddTaskToProjectVariables> varsSerializer = (AddTaskToProjectVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AddTaskToProjectData, AddTaskToProjectVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AddTaskToProjectData, AddTaskToProjectVariables> ref() {
    AddTaskToProjectVariables vars= AddTaskToProjectVariables(projectId: projectId,title: title,description: _description,dueDate: _dueDate,priority: _priority,status: status,);
    return _dataConnect.mutation("AddTaskToProject", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AddTaskToProjectTaskInsert {
  final String id;
  AddTaskToProjectTaskInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddTaskToProjectTaskInsert otherTyped = other as AddTaskToProjectTaskInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AddTaskToProjectTaskInsert({
    required this.id,
  });
}

@immutable
class AddTaskToProjectData {
  final AddTaskToProjectTaskInsert task_insert;
  AddTaskToProjectData.fromJson(dynamic json):
  
  task_insert = AddTaskToProjectTaskInsert.fromJson(json['task_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddTaskToProjectData otherTyped = other as AddTaskToProjectData;
    return task_insert == otherTyped.task_insert;
    
  }
  @override
  int get hashCode => task_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['task_insert'] = task_insert.toJson();
    return json;
  }

  AddTaskToProjectData({
    required this.task_insert,
  });
}

@immutable
class AddTaskToProjectVariables {
  final String projectId;
  final String title;
  late final Optional<String>description;
  late final Optional<Timestamp>dueDate;
  late final Optional<String>priority;
  final String status;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AddTaskToProjectVariables.fromJson(Map<String, dynamic> json):
  
  projectId = nativeFromJson<String>(json['projectId']),
  title = nativeFromJson<String>(json['title']),
  status = nativeFromJson<String>(json['status']) {
  
  
  
  
    description = Optional.optional(nativeFromJson, nativeToJson);
    description.value = json['description'] == null ? null : nativeFromJson<String>(json['description']);
  
  
    dueDate = Optional.optional((json) => json['dueDate'] = Timestamp.fromJson(json['dueDate']), defaultSerializer);
    dueDate.value = json['dueDate'] == null ? null : Timestamp.fromJson(json['dueDate']);
  
  
    priority = Optional.optional(nativeFromJson, nativeToJson);
    priority.value = json['priority'] == null ? null : nativeFromJson<String>(json['priority']);
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddTaskToProjectVariables otherTyped = other as AddTaskToProjectVariables;
    return projectId == otherTyped.projectId && 
    title == otherTyped.title && 
    description == otherTyped.description && 
    dueDate == otherTyped.dueDate && 
    priority == otherTyped.priority && 
    status == otherTyped.status;
    
  }
  @override
  int get hashCode => Object.hashAll([projectId.hashCode, title.hashCode, description.hashCode, dueDate.hashCode, priority.hashCode, status.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['projectId'] = nativeToJson<String>(projectId);
    json['title'] = nativeToJson<String>(title);
    if(description.state == OptionalState.set) {
      json['description'] = description.toJson();
    }
    if(dueDate.state == OptionalState.set) {
      json['dueDate'] = dueDate.toJson();
    }
    if(priority.state == OptionalState.set) {
      json['priority'] = priority.toJson();
    }
    json['status'] = nativeToJson<String>(status);
    return json;
  }

  AddTaskToProjectVariables({
    required this.projectId,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    required this.status,
  });
}

