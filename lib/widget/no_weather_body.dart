import 'package:flutter/material.dart';

class NoWeatherBody extends StatelessWidget {
  const NoWeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('there is no waether start ', style: TextStyle(fontSize: 30)),
            Text('searching now', style: TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
