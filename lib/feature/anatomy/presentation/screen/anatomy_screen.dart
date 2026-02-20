import 'package:flutter/material.dart';
import 'package:web_afra_test/feature/anatomy/data/datasource/anatomy_canvas_data_source.dart';
import 'package:web_afra_test/feature/anatomy/data/datasource/body_parts_data_source.dart';
import 'package:web_afra_test/feature/anatomy/data/repository/anatomy_repository.dart';
import 'package:web_afra_test/feature/anatomy/presentation/controller/anatomy_controller.dart';
import 'package:web_afra_test/feature/anatomy/presentation/widget/anatomy_header.dart';
import 'package:web_afra_test/feature/anatomy/presentation/widget/body_part_widget.dart';
import 'package:web_afra_test/feature/anatomy/presentation/widget/selected_body_part_banner.dart';
import 'package:web_afra_test/feature/anatomy/presentation/widget/zoom_controlls.dart';

class AnatomyScreen extends StatefulWidget {
  const AnatomyScreen({super.key});

  @override
  State<AnatomyScreen> createState() => _AnatomyScreenState();
}

class _AnatomyScreenState extends State<AnatomyScreen> {
  late final AnatomyController controller;
  final TransformationController transformationController =
      TransformationController();
  final ValueNotifier<double> _currentScale = ValueNotifier(_minScale);

  static const double _minScale = 1.0;
  static const double _maxScale = 5.0;
  static const double _zoomStep = 0.5;

  void _onTransformChanged() {
    print('_onTransformChanged');
    _currentScale.value = transformationController.value.getMaxScaleOnAxis();
  }

  void _zoomIn() {
    _applyZoom(_currentScale.value + _zoomStep);
  }

  void _zoomOut() {
    _applyZoom(_currentScale.value - _zoomStep);
  }

  void _applyZoom(double targetScale) {
    final next = targetScale.clamp(_minScale, _maxScale);
    final current = transformationController.value.getMaxScaleOnAxis();
    final factor = next / current;

    final m = transformationController.value;

    // scaleByDouble multiplies ALL cells including translation — wrong.
    // Instead, multiply only the rotation/scale submatrix (cols 0-2),
    // and leave the translation column (col 3: m[3], m[7], m[11]) untouched.
    final result = Matrix4(
      m[0] * factor,  m[1] * factor,  m[2] * factor,  m[3],
      m[4] * factor,  m[5] * factor,  m[6] * factor,  m[7],
      m[8] * factor,  m[9] * factor,  m[10] * factor, m[11],
      m[12],          m[13],          m[14],           m[15],
    );

    transformationController.value = result;
    // _onTransformChanged will fire from the assignment above and update
    // _currentScale, but set it explicitly too in case of float equality edge cases
    _currentScale.value = next;
  }

  // void _zoomIn() {
  //   final next = (_currentScale.value + _zoomStep).clamp(_minScale, _maxScale);
  //   // Clone current matrix and update only scale, preserving translation
  //   final matrix = transformationController.value.clone();
  //   final factor = next / matrix.getMaxScaleOnAxis();
  //   matrix.scaleByDouble(factor, factor, 1, 1);
  //   transformationController.value = matrix;
  // }

  // void _zoomOut() {
  //   final next = (_currentScale.value - _zoomStep).clamp(_minScale, _maxScale);
  //   print(transformationController.value);
  //   print(_currentScale.value);
  //   print(next);
  //   // Clone current matrix and update only scale, preserving translation
  //   var matrix = transformationController.value.clone();
  //   final factor = next / matrix.getMaxScaleOnAxis();
  //   print(factor);
  //   matrix = matrix.scaledByDouble(factor, factor, 1, 1);
  //   print(matrix);
  //   transformationController.value = matrix;
  //   print(transformationController.value.getMaxScaleOnAxis());
  //   print(_currentScale.value);
  // }

  @override
  void initState() {
    super.initState();
    controller = AnatomyController(
      anatomyRepository: AnatomyRepository(
        bodyPartsDataSource: SvgBodyPartsDataSource(),
        anatomyCanvasDataSource: SvgAnatomyCanvasDataSource(),
      ),
    );
    controller.init();

    transformationController.addListener(_onTransformChanged);
  }

  @override
  void dispose() {
    transformationController.removeListener(_onTransformChanged);
    transformationController.dispose();
    _currentScale.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AnatomyHeader(),
        floatingActionButton: ZoomControls(
          currentScale: _currentScale,
          minScale: _minScale,
          maxScale: _maxScale,
          onZoomIn: _zoomIn,
          onZoomOut: _zoomOut,
        ),
        body: GestureDetector(
          onTap: () {
            controller.selectPart(null);
          },
          child: Container(
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SelectedBodyPartBanner(controller: controller),
                Expanded(
                  child: Center(
                    heightFactor: 2,
                    child: ListenableBuilder(
                      listenable: controller,
                      builder: (context, _) {
                        if (controller.isLoading) {
                          return CircularProgressIndicator();
                        }
                        final (scaleX, scaleY) = controller.computeScale(
                          MediaQuery.sizeOf(context),
                        );
                        return Transform.scale(
                          scaleX: scaleX,
                          scaleY: scaleY,
                          child: InteractiveViewer(
                            transformationController: transformationController,
                            minScale: _minScale,
                            maxScale: _maxScale,
                            child: Stack(
                              children: controller.bodyParts
                                  .map(
                                    (part) => BodyPartWidget(
                                      bodyPart: part,
                                      isSelected:
                                          controller.selectedPart == part,
                                      canvaSize:
                                          controller.canvasSize ?? Size.zero,
                                      onTap: () => controller.selectPart(part),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: _currentScale,
                  builder: (context, value, child) =>
                      Text('current scale : $value'),
                ),
                // ── Bottom hint ──────────────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  color: const Color(0xFF1A1A2E),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.pinch, color: Colors.white38, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'برای بزرگنمایی دو انگشت خود را فاصله دهید',
                        style: TextStyle(color: Colors.white38, fontSize: 12),
                        textDirection: TextDirection.rtl,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
