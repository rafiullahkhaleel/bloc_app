import 'package:equatable/equatable.dart';

abstract class ImagePickerEvents extends Equatable {
  const ImagePickerEvents();
  @override
  List<Object> get props => [];
}

class CameraImagePicker extends ImagePickerEvents {}

class GalleryImagePicker extends ImagePickerEvents {}
