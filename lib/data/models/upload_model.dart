import 'dart:io';

class UploadModel {
  final String name;
  final String imagePath;
  UploadModel({required this.name, required this.imagePath});

  factory UploadModel.fromJson(Map<String, dynamic> json) {
    return UploadModel(name: json['name'], imagePath: 'imagePath');
  }

  UploadModel copyWith({String? name, String? imagePath}) {
    return UploadModel(
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'imagePath': imagePath};
  }
}
