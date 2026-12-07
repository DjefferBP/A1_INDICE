import 'package:a1_indice_djeffer/screens/home_screen.dart';
import 'package:a1_indice_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.push(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/background/splash.jpg",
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
                  SizedBox(height: 10),
                  Text(
                    "Destrua os asteroides",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w200,
                      color: AppColors.brancoAzulado,
                    ),
                  ),
                  SizedBox(height: 30),
                  CircularProgressIndicator(color: AppColors.brancoAzulado),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
