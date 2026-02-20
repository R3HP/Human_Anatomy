import 'package:flutter/material.dart';
import 'package:web_afra_test/feature/anatomy/data/repository/anatomy_repository.dart';
import 'package:web_afra_test/feature/anatomy/domain/entity/body_part.dart';
import 'package:web_afra_test/feature/anatomy/presentation/view_model/body_part_viewmodel.dart';

class AnatomyController extends ChangeNotifier {
  final AnatomyRepository anatomyRepository;

  List<BodyPartViewmodel> _bodyParts = [];
  BodyPartViewmodel? _selectedPart;
  Size? _canvasSize;
  bool _isLoading = false;

  AnatomyController({required this.anatomyRepository});

  List<BodyPartViewmodel> get bodyParts => _bodyParts;
  BodyPartViewmodel? get selectedPart => _selectedPart;
  Size? get canvasSize => _canvasSize;
  bool get isLoading => _isLoading;

  void selectPart(BodyPartViewmodel? part) {
    _selectedPart = _selectedPart == part ? null : part;
    notifyListeners();
  }

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    final canvas = await anatomyRepository.getAnatomyCanvas();
    _canvasSize = Size(canvas.width, canvas.height);

    final parts = await anatomyRepository.getBodyParts();
    _bodyParts = parts.map(_toViewModel).toList();

    _isLoading = false;
    notifyListeners();
  }

  (double scaleX,double scaleY) computeScale(Size screenSize) {
    if (_canvasSize == null) return (1.0,1.0);
    final scaleX = screenSize.width / _canvasSize!.width ;
    final scaleY = screenSize.height / _canvasSize!.height;
    return (scaleX.clamp(0.5, 1.8),scaleY.clamp(0.5, 1.5));
  }

  BodyPartViewmodel _toViewModel(BodyPart part) {
    const Map<String, Map<String, String>> bodyPartNames = {
      'head': {'fa': 'سر', 'en': 'Head'},
      'right_eye': {'fa': 'چشم راست', 'en': 'Right Eye'},
      'left_eye': {'fa': 'چشم چپ', 'en': 'Left Eye'},
      'neck': {'fa': 'گردن', 'en': 'Neck'},
      'right_shoulder': {'fa': 'شانه راست', 'en': 'Right Shoulder'},
      'left_shoulder': {'fa': 'شانه چپ', 'en': 'Left Shoulder'},
      'chest': {'fa': 'قفسه سینه', 'en': 'Chest'},
      'torso': {'fa': 'تنه', 'en': 'Torso'},
      'abdomen': {'fa': 'شکم', 'en': 'Abdomen'},
      'right_upper_arm': {'fa': 'بازوی راست', 'en': 'Right Upper Arm'},
      'left_upper_arm': {'fa': 'بازوی چپ', 'en': 'Left Upper Arm'},
      'right_elbow': {'fa': 'آرنج راست', 'en': 'Right Elbow'},
      'left_elbow': {'fa': 'آرنج چپ', 'en': 'Left Elbow'},
      'right_forearm': {'fa': 'ساعد راست', 'en': 'Right Forearm'},
      'left_forearm': {'fa': 'ساعد چپ', 'en': 'Left Forearm'},
      'right_wrist': {'fa': 'مچ دست راست', 'en': 'Right Wrist'},
      'left_wrist': {'fa': 'مچ دست چپ', 'en': 'Left Wrist'},
      'right_hand': {'fa': 'دست راست', 'en': 'Right Hand'},
      'left_hand': {'fa': 'دست چپ', 'en': 'Left Hand'},
      'right_hip': {'fa': 'لگن راست', 'en': 'Right Hip'},
      'left_hip': {'fa': 'لگن چپ', 'en': 'Left Hip'},
      'right_thigh': {'fa': 'ران راست', 'en': 'Right Thigh'},
      'left_thigh': {'fa': 'ران چپ', 'en': 'Left Thigh'},
      'right_knee': {'fa': 'زانوی راست', 'en': 'Right Knee'},
      'left_knee': {'fa': 'زانوی چپ', 'en': 'Left Knee'},
      'right_shin': {'fa': 'ساق پای راست', 'en': 'Right Shin'},
      'left_shin': {'fa': 'ساق پای چپ', 'en': 'Left Shin'},
      'right_ankle': {'fa': 'مچ پای راست', 'en': 'Right Ankle'},
      'left_ankle': {'fa': 'مچ پای چپ', 'en': 'Left Ankle'},
      'right_foot': {'fa': 'کف پای راست', 'en': 'Right Foot'},
      'left_foot': {'fa': 'کف پای چپ', 'en': 'Left Foot'},
      'pelvis': {'fa': 'لگن', 'en': 'Pelvis'},
    };

    return BodyPartViewmodel(
      nameInEn: bodyPartNames[part.name]?['en'] ?? part.name,
      nameInFa: bodyPartNames[part.name]?['fa'] ?? part.name,
      path: part.path.toPath(),
    );
  }
}
