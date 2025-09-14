import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Loading widget with shimmer effect
class LoadingWidget extends StatelessWidget {
  final double? height;
  final double? width;

  const LoadingWidget({
    super.key,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: height ?? 200,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

/// Loading list widget for product lists
class LoadingListWidget extends StatelessWidget {
  final int itemCount;
  final double itemHeight;

  const LoadingListWidget({
    super.key,
    this.itemCount = 6,
    this.itemHeight = 200,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: LoadingWidget(height: itemHeight),
        );
      },
    );
  }
}

/// Loading grid widget for product grids
class LoadingGridWidget extends StatelessWidget {
  final int itemCount;
  final double itemHeight;

  const LoadingGridWidget({
    super.key,
    this.itemCount = 6,
    this.itemHeight = 200,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return LoadingWidget(height: itemHeight);
      },
    );
  }
}

/// Center loading indicator
class CenterLoadingWidget extends StatelessWidget {
  final String? message;

  const CenterLoadingWidget({
    super.key,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

















