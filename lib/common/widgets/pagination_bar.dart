import 'package:flutter/material.dart';

class PaginationBar extends StatelessWidget {
  const PaginationBar({
    super.key,
    required this.hasPrevious,
    required this.hasNext,
    required this.onPrevious,
    required this.onNext,
    this.isLoading = false,
  });

  final bool hasPrevious;
  final bool hasNext;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (!hasPrevious && !hasNext) {
      return const SizedBox.shrink();
    }

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (hasPrevious)
              FilledButton.tonal(
                onPressed: isLoading ? null : onPrevious,
                child: const Text('Previous'),
              ),
            if (hasPrevious && hasNext) const SizedBox(width: 12),
            if (hasNext)
              FilledButton(
                onPressed: isLoading ? null : onNext,
                child: isLoading && hasNext
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Next'),
              ),
          ],
        ),
      ),
    );
  }
}
