import 'package:flutter/material.dart';

class Notificacion {
  final String titulo;
  final String mensaje;
  final IconData icono;
  final Color color;

  Notificacion({
    required this.titulo,
    required this.mensaje,
    required this.icono,
    required this.color,
  });
}

class DatosEjemplo {
  static List<Notificacion> notificaciones = [
    Notificacion(
      titulo: '⚠️ ALERTA DE MERMA',
      mensaje: 'La pulpa de res está próxima a vencer',
      icono: Icons.warning,
      color: Colors.orange,
    ),
    Notificacion(
      titulo: '🛒 RECORDATORIO DE COMPRA',
      mensaje: 'Te quedan 2kg de arroz',
      icono: Icons.shopping_cart,
      color: Colors.blue,
    ),
    Notificacion(
      titulo: '✨ NUEVA RECETA',
      mensaje: 'Queso Humacha añadido',
      icono: Icons.food_bank,
      color: Colors.green,
    ),
  ];
}