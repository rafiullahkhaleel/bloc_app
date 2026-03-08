import 'dart:io';

import 'package:equatable/equatable.dart';

class ImagePickerStates extends Equatable {
  final File? image;
  const ImagePickerStates({required this.image});

  ImagePickerStates copyWith({File? image}) {
    return ImagePickerStates(image: image ?? this.image);
  }

  @override
  List<Object?> get props => [image];
}
