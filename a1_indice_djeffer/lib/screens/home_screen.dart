import 'package:a1_indice_djeffer/screens/game_screen.dart';
import 'package:a1_indice_djeffer/screens/historico_screen.dart';
import 'package:a1_indice_djeffer/theme/app_colors.dart';
import 'package:a1_indice_djeffer/widgets/botao_padrao.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/background/galaxia.jpg",
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(30),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: Image.asset("assets/logo/logo.png"),
                  ),

                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: BotaoPadrao(
                      label: "Jogar",
                      backgroundColor: AppColors.azul,
                      foregroundColor: AppColors.pretoAzulado,
                      fontSize: 24,
                      onClick: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => GameScreen()),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: BotaoPadrao(
                      label: "Recordes",
                      backgroundColor: AppColors.pretoAzulado,
                      foregroundColor: AppColors.brancoAzulado,
                      fontSize: 24,
                      onClick: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => HistoricoScreen()),
                      ),
                      borderColor: AppColors.azul,
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: BotaoPadrao(
                      label: "Configurações",
                      backgroundColor: AppColors.pretoAzulado,
                      foregroundColor: AppColors.brancoAzulado,
                      fontSize: 24,
                      onClick: () => {},
                      borderColor: AppColors.azul,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
