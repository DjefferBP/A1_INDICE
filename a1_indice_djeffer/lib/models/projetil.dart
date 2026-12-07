import 'package:material_ui/material_ui.dart';

class Projetil {
  Offset pos;
  final Offset vel = Offset(0, -50);
  final String projetilSource = "assets/sprites/projetil.png";
  final double largura = 20;
  final double altura = 60;

  Projetil(this.pos);

  Rect get rect => Rect.fromLTWH(pos.dx, pos.dy, largura, altura);
}
