import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multipart_project/bloc/upload_event.dart';
import 'package:multipart_project/bloc/upload_state.dart';
import 'package:multipart_project/data/repository/upload_repository.dart';

class UploadBloc extends Bloc<UploadEvent, UploadState> {

  final UploadRepository uploadRepository;
  UploadBloc(this.uploadRepository) : super(UploadInitial()) {

    on<UploadFileEvent>((event, emit) async {
      emit(UploadLoading());
      final response = await uploadRepository.uploadFile(event.uploadModel);
      emit(UploadSuccess(response));



    });


  }
}
