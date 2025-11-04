import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../bloc/upload_bloc.dart';
import '../../bloc/upload_event.dart';
import '../../bloc/upload_state.dart';
import '../../data/models/upload_model.dart';
import 'package:image_picker/image_picker.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final TextEditingController nameController = TextEditingController();
  String? _imagePath;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _imagePath = picked.path;
      });
    }
  }

  // Future<void> _launchURL(String url) async {
  //   final Uri uri = Uri.parse(url);
  //   if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
  //     throw 'Could not launch $url';
  //   }
  // }

  Future<void>  _launchURL(String url) async {
    var _url = Uri.parse(url);
    if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $_url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload File (Multipart + BLoC)")),
      body: BlocConsumer<UploadBloc, UploadState>(
        listener: (context, state) {
          if (state is UploadSuccess) {


          }
          //   ScaffoldMessenger.of(context)
          //       .showSnackBar(SnackBar(content: Text(state.message)));
          // } else if (state is UploadFailure) {
          //   ScaffoldMessenger.of(context)
          //       .showSnackBar(SnackBar(content: Text(state.error)));
          // }
        },
        builder: (context, state) {
          if(state is UploadSuccess){

            return Image.network(
                state.message,
                width: 100,
                height: 100,
            );
            // return  ElevatedButton(
            //   onPressed:()=>_launchURL('https://www.geeksforgeeks.org'),
            //   style: ButtonStyle(
            //     backgroundColor: WidgetStateProperty.all(Colors.green),
            //     foregroundColor: WidgetStateProperty.all(Colors.white),
            //   ),
            //   child: const Text('Open in Browser'),
            // );

          }
          if (state is UploadLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _pickImage,
                  child: const Text("Select Image"),
                ),
                if (_imagePath != null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Selected: $_imagePath"),
                  ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_imagePath != null) {
                      final data = UploadModel(
                        name:"yash",
                        imagePath: _imagePath!,
                      );
                      context.read<UploadBloc>().add(UploadFileEvent(data));
                    }
                  },
                  child: const Text("Upload"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
