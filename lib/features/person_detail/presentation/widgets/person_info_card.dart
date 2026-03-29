import 'package:flutter/material.dart';

/// Person info card — stubbed since OPhim has no person API.
class PersonInfoCard extends StatelessWidget {
  const PersonInfoCard({
    super.key,
    required this.name,
  });

  final String name;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(name, style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}
