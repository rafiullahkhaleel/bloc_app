import 'package:bloc_project/bloc/switch/switch_events.dart';
import 'package:bloc_project/bloc/switch/switch_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchBloc extends Bloc<SwitchEvents, SwitchStates> {
  SwitchBloc() : super(const SwitchStates(isSwitch: false, sliderValue: .5)) {
    on<ToggleNotification>(_toggleNotification);
    on<SliderEvent>(_slider);
  }

  void _toggleNotification(
    ToggleNotification event,
    Emitter<SwitchStates> emit,
  ) {
    emit(state.copyWith(isSwitch: !state.isSwitch));
  }

  void _slider(SliderEvent event, Emitter<SwitchStates> emit) {
    emit(state.copyWith(sliderValue: event.sliderValue));
  }
}
