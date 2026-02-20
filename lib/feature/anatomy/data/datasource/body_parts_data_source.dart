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
    return parts;
  }
}
