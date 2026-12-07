import 'package:material_ui/material_ui.dart';

class Asteroide {
  Offset pos;
  final String asteroideSource;
  final double largura = 50;
  final double altura = 60;
  final Offset vel = Offset(0, 50);

  Asteroide(this.pos, this.asteroideSource);

  Rect get rect => Rect.fromLTWH(pos.dx, pos.dy, largura, altura);
}
