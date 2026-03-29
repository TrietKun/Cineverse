import 'package:flutter/material.dart';

/// Person detail page — stubbed since OPhim has no person API.
///
/// Actor/director names are available as strings in movie detail.
class PersonDetailPage extends StatelessWidget {
  const PersonDetailPage({
    super.key,
    required this.name,
  });

  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Person detail is not available with the OPhim API.\n\n'
            'Actor/director information can be found in movie details.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}
