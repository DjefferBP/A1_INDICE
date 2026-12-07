import 'package:material_ui/material_ui.dart';

class BotaoPadrao extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final double fontSize;
  final VoidCallback onClick;

  const BotaoPadrao({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.fontSize,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onClick,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      child: Text(label, style: TextStyle(fontSize: fontSize)),
    );
  }
}
