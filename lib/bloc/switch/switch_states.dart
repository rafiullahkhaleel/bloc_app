import 'package:equatable/equatable.dart';

class SwitchStates extends Equatable {
  final bool isSwitch;
  final double sliderValue;
  const SwitchStates({required this.isSwitch, required this.sliderValue});

  SwitchStates copyWith({bool? isSwitch, double? sliderValue}) {
    return SwitchStates(
      isSwitch: isSwitch ?? this.isSwitch,
      sliderValue: sliderValue ?? this.sliderValue,
    );
  }

  @override
  List<Object?> get props => [isSwitch, sliderValue];
}
