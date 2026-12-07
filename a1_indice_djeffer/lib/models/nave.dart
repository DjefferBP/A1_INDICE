import 'package:material_ui/material_ui.dart';

class Nave {
  Offset pos;
  final String naveSource = "assets/sprites/nave_vertical.png";
  final double largura = 50;
  final double altura = 200;
  final Offset vel = Offset(0, 50);

  Nave(this.pos);

  Rect get rect => Rect.fromLTWH(pos.dx, pos.dy, largura, altura);
}
