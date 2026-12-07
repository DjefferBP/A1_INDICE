import 'package:a1_indice_djeffer/game/game.dart';
import 'package:a1_indice_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class GameScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final Game _game;

  @override
  void initState() {
    super.initState();
    _game = Game(tela: MediaQuery.of(context).size);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset("assets/background/galaxia.jpg")),
          AnimatedBuilder(
            animation: _game,
            builder: (context, child) {
              return SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _buildHud(),
                        _buildAcoes(),
                        CustomPaint(painter: _GamePainter(_game)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHud() {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: BoxBorder.all(color: AppColors.azul, width: 2),
          borderRadius: BorderRadius.circular(10),
          color: AppColors.pretoAzulado,
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildPause(),
              _buildInfo(
                "PONTOS",
                Text(
                  "${_game.pontos}",
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.brancoAzulado,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              _buildInfo(
                "NÍVEL",
                Text(
                  "${_game.nivel}",
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.brancoAzulado,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              _buildInfo(
                "VIDAS",
                Row(
                  children: [
                    for (int i = 1; i <= 3; i++)
                      Icon(
                        Icons.heart_broken,
                        size: 30,
                        color: i <= _game.vidas
                            ? Colors.red
                            : Colors.transparent,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPause() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.pretoAzulado,
        border: BoxBorder.all(color: AppColors.azul),
      ),
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: IconButton(
        onPressed: () => _game.pausar(),
        icon: Icon(Icons.pause, size: 20, color: AppColors.brancoAzulado),
      ),
    );
  }

  Widget _buildInfo(String label, Widget obj) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: TextStyle(color: AppColors.cinza, fontSize: 14)),
        SizedBox(height: 5),
        obj,
      ],
    );
  }

  Widget _buildAcoes() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () => _game.moverNaveDireita(),
              icon: Container(
                decoration: BoxDecoration(
                  color: AppColors.pretoAzulado,
                  border: BoxBorder.all(color: AppColors.azul),
                ),
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                child: Icon(
                  Icons.arrow_right,
                  size: 20,
                  color: AppColors.brancoAzulado,
                ),
              ),
            ),
            IconButton(
              onPressed: () => _game.moverNaveEsquerda(),
              icon: Container(
                decoration: BoxDecoration(
                  color: AppColors.pretoAzulado,
                  border: BoxBorder.all(color: AppColors.azul),
                ),
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                child: Icon(
                  Icons.arrow_left,
                  size: 20,
                  color: AppColors.brancoAzulado,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GamePainter extends CustomPainter {
  final Game game;

  _GamePainter(this.game);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white54
      ..style = PaintingStyle.fill
      ..strokeWidth = 2;

    for (final asteroide in game.asteroides) {
      canvas.drawRect(asteroide.rect, paint);
    }

    for (final projetil in game.projeteis) {
      canvas.drawRect(projetil.rect, paint);
    }

    canvas.drawRect(game.nave.rect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
