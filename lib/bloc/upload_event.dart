
import 'package:equatable/equatable.dart';
import '../../data/models/upload_model.dart';

abstract class UploadEvent extends Equatable{
  const UploadEvent();

  @override
  List<Object> get props => [];
}

class UploadFileEvent extends UploadEvent {
  final UploadModel uploadModel;

  const UploadFileEvent(this.uploadModel);

  @override
  List<Object> get props => [uploadModel];
}
