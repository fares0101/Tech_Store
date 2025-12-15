import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class EnhancedImage extends StatefulWidget {
  final String imagePath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final bool showShimmer;

  const EnhancedImage({
    super.key,
    required this.imagePath,
    this.fit = BoxFit.contain,
    this.width,
    this.height,
    this.borderRadius,
    this.showShimmer = true,
  });

  @override
  State<EnhancedImage> createState() => _EnhancedImageState();
}

class _EnhancedImageState extends State<EnhancedImage> {
  bool _isLoading = true;
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: widget.borderRadius ?? BorderRadius.zero,
      child: Stack(
        children: [
          if (_isLoading && widget.showShimmer)
            Shimmer.fromColors(
              baseColor: Colors.grey.shade200,
              highlightColor: Colors.grey.shade50,
              child: Container(
                width: widget.width ?? double.infinity,
                height: widget.height ?? double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: widget.borderRadius,
                ),
              ),
            ),
          if (_hasError)
            Container(
              width: widget.width ?? double.infinity,
              height: widget.height ?? double.infinity,
              color: Colors.grey.shade100,
              child: Icon(
                Icons.image_not_supported_outlined,
                color: Colors.grey.shade400,
                size: 40,
              ),
            )
          else
            Image.asset(
              widget.imagePath,
              width: widget.width,
              height: widget.height,
              fit: widget.fit,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded) {
                  _isLoading = false;
                  return child;
                }
                if (frame != null) {
                  Future.microtask(() {
                    if (mounted) {
                      setState(() => _isLoading = false);
                    }
                  });
                  return AnimatedOpacity(
                    opacity: frame == null ? 0 : 1,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: child,
                  );
                }
                return SizedBox(
                  width: widget.width,
                  height: widget.height,
                );
              },
              errorBuilder: (context, error, stackTrace) {
                Future.microtask(() {
                  if (mounted) {
                    setState(() {
                      _isLoading = false;
                      _hasError = true;
                    });
                  }
                });
                return SizedBox.shrink();
              },
            ),
        ],
      ),
    );
  }
}
