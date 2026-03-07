import 'package:bloc_project/bloc/switch/switch_bloc.dart';
import 'package:bloc_project/bloc/switch/switch_events.dart';
import 'package:bloc_project/bloc/switch/switch_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchScreen extends StatelessWidget {
  const SwitchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Switch Example')),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text('Notification', style: TextStyle(fontSize: 20)),
                BlocBuilder<SwitchBloc, SwitchStates>(
                  buildWhen: (p, c) => p.isSwitch != c.isSwitch,
                  builder: (context, state) {
                    return Switch(
                      value: state.isSwitch,
                      onChanged: (value) {
                        context.read<SwitchBloc>().add(ToggleNotification());
                      },
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 50),
            BlocBuilder<SwitchBloc, SwitchStates>(
              buildWhen: (p, c) => p.sliderValue != c.sliderValue,
              builder: (context, state) {
                return Container(
                  height: 250,
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: state.sliderValue),
                    borderRadius: .circular(15),
                  ),
                );
              },
            ),
            SizedBox(height: 50),
            BlocBuilder<SwitchBloc, SwitchStates>(
              buildWhen: (p, c) => p.sliderValue != c.sliderValue,
              builder: (context, state) {
                return Slider(
                  value: state.sliderValue,
                  onChanged: (value) {
                    context.read<SwitchBloc>().add(
                      SliderEvent(sliderValue: value),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
