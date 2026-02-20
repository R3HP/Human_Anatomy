import 'package:flutter/services.dart';
import 'package:web_afra_test/feature/anatomy/domain/entity/anatomy_canvas.dart';
import 'package:xml/xml.dart';

abstract class AnatomyCanvasDataSource {
  Future<AnatomyCanvas> getAnatomyCanvas();
}

class SvgAnatomyCanvasDataSource implements AnatomyCanvasDataSource {
  @override
  Future<AnatomyCanvas> getAnatomyCanvas() async {
    final svgData = await rootBundle.loadString('assets/svg/front_labeled_patient_view.svg');
    final document = XmlDocument.parse(svgData);
    final svgElement = document.findAllElements('svg').first;
    final width = double.parse(svgElement.getAttribute('width') ?? '0');
    final height = double.parse(svgElement.getAttribute('height') ?? '0');
    return AnatomyCanvas(width: width, height: height);
  }
}
