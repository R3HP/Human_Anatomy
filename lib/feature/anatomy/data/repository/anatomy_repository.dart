import 'package:web_afra_test/feature/anatomy/data/datasource/body_parts_data_source.dart';
import 'package:web_afra_test/feature/anatomy/domain/entity/body_part.dart';

class AnatomyRepository {
  final BodyPartsDataSource bodyPartsDataSource;

  AnatomyRepository({required this.bodyPartsDataSource});

  Future<List<BodyPart>> getBodyParts() {
    return bodyPartsDataSource.getBodyParts();
  }
}
