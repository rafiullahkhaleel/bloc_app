import 'package:bloc_project/bloc/switch/switch_events.dart';
import 'package:bloc_project/bloc/switch/switch_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchBloc extends Bloc<SwitchEvents, SwitchStates> {
  SwitchBloc() : super(const SwitchStates(isSwitch: false)) {
    on<ToggleNotification>(_toggleNotification);
  }
  void _toggleNotification(
    ToggleNotification event,
    Emitter<SwitchStates> emit,
  ) {
    emit(state.copyWith(isSwitch: !state.isSwitch));
  }
}
