import 'package:flutter/material.dart';

/// Release jobs supply the version for this platform and a UTC calendar date.
class ReleaseDetails extends StatelessWidget {
  const ReleaseDetails({
    super.key,
    this.version = const String.fromEnvironment('APP_VERSION'),
    this.date = const String.fromEnvironment('RELEASE_DATE'),
  });

  final String version;
  final String date;

  @override
  Widget build(BuildContext context) {
    final day = DateTime.tryParse(date);
    final label = day == null
        ? 'Unreleased'
        : 'Released ${MaterialLocalizations.of(context).formatFullDate(day)}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(version.isEmpty ? 'Development build' : version),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
