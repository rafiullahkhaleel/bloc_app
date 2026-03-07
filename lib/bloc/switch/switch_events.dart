import 'package:equatable/equatable.dart';

abstract class SwitchEvents extends Equatable {
  const SwitchEvents();
  @override
  List<Object> get props => [];
}

class ToggleNotification extends SwitchEvents {}

class SliderEvent extends SwitchEvents {
  final double sliderValue;
  const SliderEvent({required this.sliderValue});
}
