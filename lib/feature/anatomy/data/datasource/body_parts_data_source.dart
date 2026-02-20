import 'package:flutter/services.dart';
import 'package:web_afra_test/feature/anatomy/data/model/path_recorder.dart';
import 'package:web_afra_test/feature/anatomy/domain/entity/body_part.dart';
import 'package:xml/xml.dart';
import 'package:path_parsing/path_parsing.dart' as parser;

abstract class BodyPartsDataSource {
  Future<List<BodyPart>> getBodyParts();
}

class SvgBodyPartsDataSource implements BodyPartsDataSource {
  @override
  Future<List<BodyPart>> getBodyParts() async {
    final svgData = await rootBundle.loadString(
      'assets/svg/front_labeled_patient_view.svg',
    );

    final document = XmlDocument.parse(svgData);
    final paths = document.findAllElements('path');
    final elipses = document.findAllElements('ellipse');

    List<BodyPart> parts = [];

    for (var i = 0; i < paths.length; i++) {
      final svgPathElement = paths.elementAt(i);
      final d = svgPathElement.getAttribute('d');
      if (d != null) {
        final path = PathRecorder();
        parser.writeSvgPathDataToPath(d, path);
        parts.add(
          BodyPart(name: svgPathElement.getAttribute('id') ?? '', path: path),
        );
      }
    }

    for (var i = 0; i < elipses.length; i++) {
      final svgPathElement = elipses.elementAt(i);
      final cx = svgPathElement.getAttribute('cx');
      final cy = svgPathElement.getAttribute('cy');
      final rx = svgPathElement.getAttribute('rx');
      final ry = svgPathElement.getAttribute('ry');
      if (cx != null && cy != null && rx != null && ry != null) {
        final path = PathRecorder();
        path.addOval(
          double.tryParse(cx) ?? 0,
          double.tryParse(cy) ?? 0,
          double.tryParse(rx) ?? 0,
          double.tryParse(ry) ?? 0,
        );
        parts.add(
          BodyPart(path: path, name: svgPathElement.getAttribute('id') ?? ''),
        );
      }
    }
    return parts;
  }
}
