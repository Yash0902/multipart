// /*
// import 'package:multipart_project/data/network/apihandler.dart';
//
// class BaseRepository<T> {
//   final ApiHandler api;
//   final String endpoint;
//   final T Function(Map<String, dynamic>) fromJson;
//
//   BaseRepository({
//     required this.api,
//     required this.endpoint,
//     required this.fromJson,
//   });
//
//   Future<List<T>> fetch() async {
//     try {
//       final response = await api.getAll(endpoint);
//       return (response as List).map((e) => fromJson(e)).toList();
//     } catch (error) {
//       throw Exception("Error fetching data: $error");
//     }
//   }
//
//   Future<T> fetchSingledata() async {
//     try {
//       final response = await api.getAll(endpoint);
//       return fromJson(response);
//     } catch (error) {
//       throw Exception("error from baseRepository $error");
//     }
//   }
// }
// */
