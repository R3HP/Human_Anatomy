import 'package:flutter/material.dart';
import 'package:path_parsing/path_parsing.dart';

class PathRecorder extends PathProxy {
  final List<String> commands = [];

  @override
  void close() {
    commands.add('close()');
  }

  @override
  void cubicTo(double x1, double y1, double x2, double y2, double x3, double y3) {
    commands.add('cubicTo($x1, $y1, $x2, $y2, $x3, $y3)');
  }

  @override
  void lineTo(double x, double y) {
    commands.add('lineTo($x, $y)');
  }

  @override
  void moveTo(double x, double y) {
    commands.add('moveTo($x, $y)');
  }

  void addOval(double centerX, double centerY,double width, double height) {
    commands.add('addOval($centerX,$centerY,$width,$height)');
  }

  

  Path toPath(){
    final p = Path();
    for (var command in commands) {
      if (command.startsWith('moveTo')) {
        final args = command.substring(7, command.length - 1).split(',').map((e) => double.parse(e.trim())).toList();
        p.moveTo(args[0], args[1]);
      } else if (command.startsWith('lineTo')) {
        final args = command.substring(7, command.length - 1).split(',').map((e) => double.parse(e.trim())).toList();
        p.lineTo(args[0], args[1]);
      } else if (command.startsWith('cubicTo')) {
        final args = command.substring(8, command.length - 1).split(',').map((e) => double.parse(e.trim())).toList();
        p.cubicTo(args[0], args[1], args[2], args[3], args[4], args[5]);
      } else if (command.startsWith('addOval')) {
        final args = command.substring(8, command.length - 1).split(',').map((e) => double.parse(e.trim())).toList();
        p.addOval(Rect.fromCenter(center: Offset(args[0], args[1]), width: args[2], height: args[3]));
      } else if (command == 'close()') {
        p.close();
      }
    }
    return p;
  }

}