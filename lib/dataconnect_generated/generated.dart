library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_project.dart';

part 'list_my_projects.dart';

part 'add_task_to_project.dart';

part 'update_task_status.dart';







class ExampleConnector {
  
  
  CreateProjectVariablesBuilder createProject ({required String name, }) {
    return CreateProjectVariablesBuilder(dataConnect, name: name,);
  }
  
  
  ListMyProjectsVariablesBuilder listMyProjects () {
    return ListMyProjectsVariablesBuilder(dataConnect, );
  }
  
  
  AddTaskToProjectVariablesBuilder addTaskToProject ({required String projectId, required String title, required String status, }) {
    return AddTaskToProjectVariablesBuilder(dataConnect, projectId: projectId,title: title,status: status,);
  }
  
  
  UpdateTaskStatusVariablesBuilder updateTaskStatus ({required String id, required String status, }) {
    return UpdateTaskStatusVariablesBuilder(dataConnect, id: id,status: status,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-west1',
    'example',
    'bionztrade',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
