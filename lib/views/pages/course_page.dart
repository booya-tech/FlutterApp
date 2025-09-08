import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_app/data/classes/activity_class.dart';
import 'package:http/http.dart' as http;

const kRandomEndpoint = 'https://bored-api.appbrewery.com/random';

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});
  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  late Future<Activity> _future;

  @override
  void initState() {
    super.initState();
    _future = _fetchActivity();
  }

  Future<Activity> _fetchActivity() async {
    final res = await http.get(
      Uri.parse(kRandomEndpoint),
      headers: {'Accept': 'application/json'},
    );

    if (res.statusCode == 200) {
      final map = jsonDecode(res.body) as Map<String, dynamic>;
      return Activity.fromJson(map);
    }

    // The API is rate-limited; surface 429 separately for clarity.
    if (res.statusCode == 429) {
      throw Exception('Too many requests — please try again in a moment.');
    }
    throw Exception('HTTP ${res.statusCode}: ${res.reasonPhrase}');
  }

  void _reload() {
    setState(() {
      _future = _fetchActivity();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bored API Demo'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _reload),
        ],
      ),
      body: FutureBuilder<Activity>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return _ErrorView(error: snap.error, onRetry: _reload);
          }
          final a = snap.data!;
          return RefreshIndicator(
            onRefresh: () async => _reload(),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  elevation: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          a.activity,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _Chip(label: 'Type', value: a.type),
                            _Chip(
                              label: 'Participants',
                              value: '${a.participants}',
                            ),
                            _Chip(
                              label: 'Price',
                              value: a.price.toStringAsFixed(2),
                            ),
                            _Chip(
                              label: 'Availability',
                              value: a.availability.toStringAsFixed(2),
                            ),
                            _Chip(label: 'Duration', value: a.duration),
                            _Chip(
                              label: 'Kid Friendly',
                              value: a.kidFriendly ? 'Yes' : 'No',
                            ),
                            _Chip(
                              label: 'Accessibility',
                              value: a.accessibility,
                            ),
                            _Chip(label: 'Key', value: a.key),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text.rich(
        TextSpan(
          text: '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w600),
          children: [
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.error, required this.onRetry});
  final Object? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text(
              'Something went wrong',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('$error', textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
