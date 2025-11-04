// import 'package:multipart_project/data/baseRepository.dart';
// import 'package:multipart_project/data/models/upload_model.dart';
// import 'package:multipart_project/data/network/apihandler.dart';
// import 'package:http/http.dart' as http;
//
//
// class UploadRepository extends BaseRepository<UploadModel> {
//
//   UploadRepository(ApiHandler api)
//     : super(
//         api: api,
//         endpoint: "upload",
//         fromJson: (json) => UploadModel.fromJson(json),
//       );
//
//   Future<void> uploadImage() async {
//     var uri = Uri.parse("https://example.com/upload");
//
//     var request = http.MultipartRequest('POST', uri);
//
//     request.fields['user_id'] = '123';
//     request.fields['description'] = 'My profile picture';
//
//     // Add file
//     var file = await http.MultipartFile.fromPath(
//       'image',
//       'path/to/image.jpg',
//     );
//     request.files.add(file);
//
//     // Optional headers
//     request.headers['Authorization'] = 'Bearer token_here';
//
//     // Send request
//     var streamedResponse = await request.send();
//
//     // Convert streamed response to normal Response
//     var response = await http.Response.fromStream(streamedResponse);
//
//     print(response.statusCode);
//     print(response.body);
//   }
//
//
// }

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/upload_model.dart';

class UploadRepository {
  final String baseUrl = "https://api.escuelajs.co/api/v1/files/upload";

  Future<String> uploadFile(UploadModel data) async {
    try {

      var request = http.MultipartRequest('POST', Uri.parse(baseUrl));

      var file = await http.MultipartFile.fromPath('file', data.imagePath);

      request.files.add(file);


      var response = await request.send();

      if (response.statusCode == 201 ||  response.statusCode == 200) {
        var resBody = await http.Response.fromStream(response);
        final jsonData = jsonDecode(resBody.body);
        print("Original Name: ${jsonData['originalname']}");
        print("File Name: ${jsonData['filename']}");

        return "${jsonData['location']}";




      } else {
        return "Upload failed with status: ${response.statusCode}";
      }
    } catch (e) {
      print("Error: $e");
      return "Error: $e";
    }
  }

}
