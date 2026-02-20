import 'package:flutter/material.dart';

// class ZoomControlls extends StatelessWidget {
//   const ZoomControlls({
//     super.key,
//     required this.controller,
//     required this.zoomInCallback,
//     required this.zoomOutCallback,
//   });

//   final TransformationController controller;

//   final VoidCallback zoomInCallback;
//   final VoidCallback zoomOutCallback;

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 55,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Align(
//             alignment: AlignmentDirectional.centerEnd,
//             child: FloatingActionButton.small(
//               heroTag: 'zoom_in',
//               onPressed: zoomInCallback,
//               tooltip: 'Zoom in',
//               child: const Icon(Icons.zoom_in),
//             ),
//           ),
//           const SizedBox(height: 8),
//           Align(
//             alignment: AlignmentDirectional.centerStart,
//             child: FloatingActionButton.small(
//               heroTag: 'zoom_in',
//               onPressed: zoomOutCallback,
//               tooltip: 'Zoom in',
//               child: const Icon(Icons.zoom_out),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class ZoomControls extends StatelessWidget {
  const ZoomControls({
    super.key,
    required this.currentScale,
    required this.minScale,
    required this.maxScale,
    required this.onZoomIn,
    required this.onZoomOut,
  });

  final ValueNotifier<double> currentScale;
  final double minScale;
  final double maxScale;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: currentScale,
      builder: (context, scale, _) {
        final canZoomIn = scale < maxScale;
        final canZoomOut = scale > minScale;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: canZoomIn ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: AnimatedOpacity(
                opacity: canZoomIn ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: FloatingActionButton.small(
                  heroTag: 'zoom_in',
                  onPressed: canZoomIn ? onZoomIn : null,
                  tooltip: 'Zoom in',
                  child: const Icon(Icons.add),
                ),
              ),
            ),
            const SizedBox(height: 8),
            AnimatedScale(
              scale: canZoomOut ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: AnimatedOpacity(
                opacity: canZoomOut ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: FloatingActionButton.small(
                  heroTag: 'zoom_out',
                  onPressed: canZoomOut ? onZoomOut : null,
                  tooltip: 'Zoom out',
                  child: const Icon(Icons.remove),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
