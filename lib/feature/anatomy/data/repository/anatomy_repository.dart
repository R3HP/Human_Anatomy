import 'package:web_afra_test/feature/anatomy/data/datasource/anatomy_canvas_data_source.dart';
import 'package:web_afra_test/feature/anatomy/data/datasource/body_parts_data_source.dart';
import 'package:web_afra_test/feature/anatomy/domain/entity/anatomy_canvas.dart';
import 'package:web_afra_test/feature/anatomy/domain/entity/body_part.dart';

class AnatomyRepository {
  final BodyPartsDataSource bodyPartsDataSource;
  final AnatomyCanvasDataSource anatomyCanvasDataSource;

  AnatomyRepository({required this.bodyPartsDataSource, required this.anatomyCanvasDataSource});

  

  Future<List<BodyPart>> getBodyParts() {
    return bodyPartsDataSource.getBodyParts();
  }


  Future<AnatomyCanvas> getAnatomyCanvas() {
    return anatomyCanvasDataSource.getAnatomyCanvas();
  }

}