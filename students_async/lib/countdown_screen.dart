import 'dart:async';

import 'package:flutter/material.dart';

import 'api/countdown.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  late final Stream<int> _stream = countdown(10);
  int _left = 10;
  late StreamSubscription<int> _sub;
  bool _useSubscription = false;

  @override
  void initState() {
    super.initState();

    _sub = countdown(10).listen((i) {
      setState(() {
        _left = i;
      });
    });
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Countdown')),
      body: Column(
        children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('StreamBuilder')),
              ButtonSegment(value: true, label: Text('Subscription')),
            ],
            selected: {_useSubscription},
            onSelectionChanged: (selection) {
              setState(() {
                _useSubscription = selection.first;
              });
            },
          ),
          Expanded(
            child: Center(
              child: _useSubscription
                  ? Text(
                      '$_left',
                      style: Theme.of(context).textTheme.displayLarge,
                    )
                  : StreamBuilder<int>(
                      stream: _stream,
                      builder: (context, snapshot) {
                        return Text(
                          '${snapshot.data ?? 10}',
                          style: Theme.of(context).textTheme.displayLarge,
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
