import 'package:flutter/material.dart';
import 'package:aad/core/constants/app_constants.dart';

/// Downloads a deferred library before building the page that lives in it
class DeferredPage extends StatefulWidget {
  /// The library's `loadLibrary` function
  final Future<void> Function() load;

  /// Builds the page; only called once [load] has completed
  final WidgetBuilder builder;

  const DeferredPage({super.key, required this.load, required this.builder});

  @override
  State<DeferredPage> createState() => _DeferredPageState();
}

class _DeferredPageState extends State<DeferredPage> {
  late Future<void> _loading = widget.load();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loading,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) return _buildError();
        return widget.builder(context);
      },
    );
  }

  /// Shown when the chunk cannot be downloaded, e.g. the connection dropped
  Widget _buildError() {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppConstants.spacingM,
          children: [
            const Icon(Icons.cloud_off, size: 48),
            IconButton.filled(
              onPressed: () => setState(() {
                _loading = widget.load();
              }),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
      ),
    );
  }
}
