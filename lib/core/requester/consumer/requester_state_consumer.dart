import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/core/requester/requester.dart';
import 'package:portfolio/core/requester/state/requester_state.dart';

class RequesterStateConsumer<T> extends StatelessWidget {
  const RequesterStateConsumer({
    super.key,
    required this.requester,
    required this.builder,
    this.listener,
  });

  final Requester<T> requester;
  final void Function(BuildContext context, RequesterState<T> state)? listener;
  final Widget Function(BuildContext context, RequesterState<T> state) builder;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Requester<T>, RequesterState<T>>(
      bloc: requester,
      listener: (context, state) => listener?.call(context, state),
      builder: (context, state) {
        return builder(context, state);
      },
    );
  }
}
