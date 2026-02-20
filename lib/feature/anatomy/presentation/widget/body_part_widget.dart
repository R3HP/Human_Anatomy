import 'package:flutter/material.dart';
import 'package:web_afra_test/feature/anatomy/presentation/view_model/body_part_viewmodel.dart';

class BodyPartWidget extends StatelessWidget {
  final BodyPartViewmodel bodyPart;
  final bool isSelected;
  final VoidCallback onTap;
  final Size canvaSize;

  const BodyPartWidget({
    super.key,
    required this.bodyPart,
    required this.isSelected,
    required this.onTap,
    required this.canvaSize
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        size: canvaSize,
        painter: TestSingleSvgPainter(
          path: bodyPart.path,
          callback: onTap,
          isSelected: isSelected,
          strokeColor: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}

class TestSingleSvgPainter extends CustomPainter {
  final Path path;
  final VoidCallback callback;
  final bool isSelected;
  final Color strokeColor;

  TestSingleSvgPainter({
    required this.path,
    required this.callback,
    required this.isSelected,
    required this.strokeColor,
  });

  @override
  bool? hitTest(Offset position) {
    print('hitTest called with position: $position');
    final contains = path.contains(position);
    return contains;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawPath(path, paint);

    if (isSelected) {
      final fillpaint = Paint()
        ..color = Colors.red
        ..style = PaintingStyle.fill;

      canvas.drawPath(path, fillpaint);
    }
  }

  @override
  bool shouldRepaint(covariant TestSingleSvgPainter oldDelegate) {
    print(
      'shouldRepaint called: old isHit=${oldDelegate.isSelected}, new isHit=$isSelected',
    );
    return oldDelegate.isSelected != isSelected;
  }
}
