import 'dart:async';
import 'dart:math';
import 'dart:io';

abstract class Preparable { Future<void> preparar(); }
abstract class Imprimible { String obtenerDescripcion(); }

abstract class Bebida implements Preparable, Imprimible {
  final String nombre; final double precio; final int tiempoPreparacionSegundos;
  Bebida(this.nombre, this.precio, this.tiempoPreparacionSegundos);
}

class Cafe extends Bebida {
  Cafe() : super('Café', 1.50, 8);
  @override Future<void> preparar() async {
    print('Preparando $nombre...');
    print('$nombre: ${Random().nextInt(61) + 10}% completado');
    await Future.delayed(Duration(seconds: tiempoPreparacionSegundos));
    print('$nombre: 100% completado\n$nombre listo!');
  }
  @override String obtenerDescripcion() => 'Bebida: $nombre, Precio: \$$precio';
}

class Te extends Bebida {
  Te() : super('Té', 1.20, 6);
  @override Future<void> preparar() async {
    print('Preparando $nombre...');
    print('$nombre: ${Random().nextInt(61) + 10}% completado');
    await Future.delayed(Duration(seconds: tiempoPreparacionSegundos));
    print('$nombre: 100% completado\n$nombre listo!');
  }
  @override String obtenerDescripcion() => 'Bebida: $nombre, Precio: \$$precio';
}

class Jugo extends Bebida {
  Jugo() : super('Jugo Natural', 2.00, 10);
  @override Future<void> preparar() async {
    print('Preparando $nombre...');
    print('$nombre: ${Random().nextInt(61) + 10}% completado');
    await Future.delayed(Duration(seconds: tiempoPreparacionSegundos));
    print('$nombre: 100% completado\n$nombre listo!');
  }
  @override String obtenerDescripcion() => 'Bebida: $nombre, Precio: \$$precio';
}

class IdGenerator { static int _counter = 0; static int nextId() => ++_counter; }

class Pedido {
  final int id; final List<Bebida> bebidas = [];
  Pedido() : id = IdGenerator.nextId();
  void agregarBebida(Bebida bebida) { bebidas.add(bebida); }
  
  void mostrarPedido() {
    print('\n=== PEDIDO #$id RECIBIDO ===');
    for (final bebida in bebidas) {
      print(' - ${bebida.nombre}');
    }
  }
  
  Future<void> procesarPedido() async {
    print('=== INICIANDO PREPARACIÓN PEDIDO #$id ===');
    for (final bebida in bebidas) await bebida.preparar();
    print('=== PEDIDO #$id ENTREGADO ===\n');
  }
}

class SistemaCafeteria {
  final Random _random = Random(); bool _sistemaActivo = false;
  final _bebidasDisponibles = [() => Cafe(), () => Te(), () => Jugo()];

  Future<void> iniciar() async {
    _sistemaActivo = true;
    print('=== SISTEMA DE CAFETERÍA INICIADO ===\nPara detener manualmente, presiona Ctrl+C\n');
    
    while (_sistemaActivo) {
      final pedido = Pedido();
      for (int i = 0; i < _random.nextInt(3) + 1; i++) {
        pedido.agregarBebida(_bebidasDisponibles[_random.nextInt(3)]());
      }
      pedido.mostrarPedido();
      await pedido.procesarPedido();
      await Future.delayed(Duration(seconds: _random.nextInt(4) + 2));
    }
  }

  void detener() { _sistemaActivo = false; print('\n=== SISTEMA DETENIDO ==='); }
}

void main() {
  final sistema = SistemaCafeteria();
  ProcessSignal.sigint.watch().listen((_) { sistema.detener(); exit(0); });
  sistema.iniciar();
}