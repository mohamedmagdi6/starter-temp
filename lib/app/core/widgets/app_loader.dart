import 'package:flutter/material.dart';

/// Reusable loading indicator component
class AppLoader extends StatelessWidget {

  const AppLoader({
    super.key,
    this.size = 40,
    this.color,
    this.strokeWidth = 4,
  });

  const AppLoader.small({
    super.key,
    this.size = 20,
    this.color,
    this.strokeWidth = 2,
  });

  const AppLoader.large({
    super.key,
    this.size = 60,
    this.color,
    this.strokeWidth = 5,
  });
  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(
            color ?? Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

/// Full-screen loading overlay
class AppLoadingOverlay extends StatelessWidget {

  const AppLoadingOverlay({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppLoader(),
                if (message != null) ...[
                  const SizedBox(height: 16),
                  Text(message!, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
