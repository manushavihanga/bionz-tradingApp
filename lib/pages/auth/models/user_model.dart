class UserModel {
  String id;
  String email;
  String name;
 

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    
  });

  // Factory method to create a UserModel from a JSON object
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      
    );
  }

  // Method to convert a UserModel to a JSON object
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      
    };
  }
}
