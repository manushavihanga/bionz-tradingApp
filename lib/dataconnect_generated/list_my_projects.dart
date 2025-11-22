part of 'generated.dart';

class ListMyProjectsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListMyProjectsVariablesBuilder(this._dataConnect, );
  Deserializer<ListMyProjectsData> dataDeserializer = (dynamic json)  => ListMyProjectsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListMyProjectsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListMyProjectsData, void> ref() {
    
    return _dataConnect.query("ListMyProjects", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListMyProjectsProjects {
  final String id;
  final String name;
  final String? description;
  final Timestamp? dueDate;
  ListMyProjectsProjects.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  dueDate = json['dueDate'] == null ? null : Timestamp.fromJson(json['dueDate']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyProjectsProjects otherTyped = other as ListMyProjectsProjects;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    description == otherTyped.description && 
    dueDate == otherTyped.dueDate;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, description.hashCode, dueDate.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    if (dueDate != null) {
      json['dueDate'] = dueDate!.toJson();
    }
    return json;
  }

  ListMyProjectsProjects({
    required this.id,
    required this.name,
    this.description,
    this.dueDate,
  });
}

@immutable
class ListMyProjectsData {
  final List<ListMyProjectsProjects> projects;
  ListMyProjectsData.fromJson(dynamic json):
  
  projects = (json['projects'] as List<dynamic>)
        .map((e) => ListMyProjectsProjects.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyProjectsData otherTyped = other as ListMyProjectsData;
    return projects == otherTyped.projects;
    
  }
  @override
  int get hashCode => projects.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['projects'] = projects.map((e) => e.toJson()).toList();
    return json;
  }

  ListMyProjectsData({
    required this.projects,
  });
}

