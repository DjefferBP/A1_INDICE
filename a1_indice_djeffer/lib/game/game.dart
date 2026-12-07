import 'dart:math';

import 'package:a1_indice_djeffer/models/asteroide.dart';
import 'package:a1_indice_djeffer/models/nave.dart';
import 'package:a1_indice_djeffer/models/projetil.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

class Game extends ChangeNotifier {
  final List<Asteroide> asteroides = [];
  final List<Projetil> projeteis = [];
  late final Nave nave;
  final Size tela;

  late Ticker _ticker;

  final List<String> _listaDeASteroidSource = [
    "assets/asteroid_1.png",
    "assets/asteroid_2.png",
    "assets/asteroid_3.png",
  ];

  Duration _ultimo = Duration.zero;
  Duration _ultimoSpawn = Duration.zero;

  Game({required this.tela}) {
    nave = Nave(Offset(tela.width / 2, 0 + 20));
    comecar();
  }

  int vidas = 3;
  bool ehFimDeJogo = false;
  bool estaPausado = false;
  int pontos = 0;
  int nivel = 1;

  final List<int> _sequenciaAsteroids = [2, 1, 3, 2, 3, 1, 2, 1, 3, 3];
  int _atual = 0;

  final Random _random = Random();

  Duration intervaloAsteroides = Duration(milliseconds: 1500);

  bool colidiu(Rect projetil, Rect asteroid) {
    return projetil.overlaps(asteroid);
  }

  void _tick(Duration elapsed) {
    if (ehFimDeJogo || estaPausado) return;

    final dt = (elapsed - _ultimo).inMicroseconds / 1e6;
    _ultimo = elapsed;
    _ultimoSpawn -= elapsed;

    for (final projetil in projeteis) {
      projetil.pos += Offset(0, projetil.vel.dy * dt);
    }
    for (final asteroid in asteroides) {
      asteroid.pos += Offset(0, asteroid.vel.dy * dt);
    }

    removerProjeteis();
    removerAsteroidsEValidar();

    if (ehFimDeJogo) return;

    for (int i = projeteis.length - 1; i >= 0; i--) {
      for (int j = asteroides.length - 1; j >= 0; j++) {
        if (colidiu(projeteis[i].rect, asteroides[j].rect)) {
          projeteis.removeAt(i);
          asteroides.removeAt(j);

          pontos += 10;
          verificarNivelPontos();
          continue;
        }
      }
    }

    if (_ultimoSpawn > intervaloAsteroides) {
      _ultimoSpawn = Duration.zero;
      _spawnarAsteroide();
    }

    notifyListeners();
  }

  void verificarNivelPontos() {
    if (nivel == 5) return;

    if (pontos >= 400) {
      intervaloAsteroides = Duration(milliseconds: 800);
      nivel = 5;
      return;
    }
    if (pontos > 300 && pontos < 390) {
      intervaloAsteroides = Duration(milliseconds: 900);
      nivel = 4;
      return;
    }
    if (pontos > 200 && pontos < 290) {
      intervaloAsteroides = Duration(milliseconds: 1100);
      nivel = 3;
      return;
    }
    if (pontos > 100 && pontos < 190) {
      intervaloAsteroides = Duration(milliseconds: 1300);
      nivel = 2;
      return;
    }

    nivel = 1;
    intervaloAsteroides = Duration(milliseconds: 1500);
    return;
  }

  void _comecar() {
    _ticker = Ticker(_tick)..start();
  }

  void removerProjeteis() {
    for (int i = projeteis.length - 1; i >= 0; i--) {
      if (saiuProjetilDaTela(projeteis[i])) {
        projeteis.removeAt(i);
      }
    }
  }

  void removerAsteroidsEValidar() {
    for (int i = projeteis.length - 1; i >= 0; i--) {
      if (saiuProjetilDaTela(projeteis[i])) {
        projeteis.removeAt(i);
        vidas -= 1;

        if (vidas <= 0) {
          _gameOver();
        }
      }
    }
  }

  void _spawnarAsteroide() {
    if (ehFimDeJogo || estaPausado) return;

    final Offset posicao = _obterPosicaoAsteroide();

    final asteroide = Asteroide(
      posicao,
      _listaDeASteroidSource[_random.nextInt(_listaDeASteroidSource.length)],
    );

    asteroides.add(asteroide);
  }

  Offset _obterPosicaoAsteroide() {
    if ((_atual + 1) == _sequenciaAsteroids.length) {
      _atual = 0;
    }

    final loc = _sequenciaAsteroids[_atual];

    final ofsset = _obterOffsetPorPosicao(loc);
    _atual++;

    return ofsset;
  }

  Offset _obterOffsetPorPosicao(int loc) {
    if (loc == 1) {
      return Offset(0 + 20, 0 + 20);
    } else if (loc == 2) {
      return Offset(tela.width / 2, 0 + 20);
    }

    return Offset(tela.width - 20, 0 + 20);
  }

  bool saiuProjetilDaTela(Projetil projetil) {
    return projetil.pos.dy < 0;
  }

  bool saiuAsteroidDaTela(Asteroide asteroid) {
    return asteroid.pos.dy > tela.height - 20;
  }

  void moverNaveDireita() {
    final double novoX = (nave.pos.dx + 50).clamp(0.0, tela.width - 20);
    nave.pos += Offset(novoX, 0);
    notifyListeners();
  }

  void moverNaveEsquerda() {
    final double novoX = (nave.pos.dx - 50).clamp(0.0, tela.width - 20);
    nave.pos += Offset(novoX, 0);
    notifyListeners();
  }

  void atirar() {
    final dy = nave.rect.topCenter.dy + 20;
    final projetil = Projetil(Offset(nave.pos.dx, dy));

    projeteis.add(projetil);
    notifyListeners();
  }

  void _finalizar() {
    _ticker.dispose();
  }

  void pausar() {
    estaPausado = true;
    _ticker.stop();
  }

  void resume() {
    _ticker.start();
  }

  void _gameOver() {
    ehFimDeJogo = true;
    _finalizar();
  }

  void comecar() {
    _comecar();
  }
}
