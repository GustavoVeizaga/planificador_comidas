import 'package:flutter/material.dart';

class NotificacionesScreen extends StatelessWidget {
  const NotificacionesScreen({super.key});

  final List<Map<String, dynamic>> _notificaciones = const [
    {
      'id': 1,
      'titulo': '¡Precio del Tomate bajó!',
      'mensaje': 'El precio en el Mercado Abasto bajó un 15%. ¡Buen momento para comprar!',
      'hora': 'Hace 5 min',
      'leido': false,
      'tipo': 'precio',
      'icono': Icons.trending_down,
    },
    {
      'id': 2,
      'titulo': 'Nueva receta de @chef_mario',
      'mensaje': 'Ha publicado "Pique Macho Estilo Cochala". ¡Míralo ahora!',
      'hora': 'Hace 2 horas',
      'leido': false,
      'tipo': 'comunidad',
      'icono': Icons.restaurant_menu,
    },
    {
      'id': 3,
      'titulo': 'Recordatorio de Compras',
      'mensaje': 'Tienes 5 ingredientes pendientes para el Almuerzo de mañana.',
      'hora': 'Hace 5 horas',
      'leido': true,
      'tipo': 'sistema',
      'icono': Icons.shopping_cart,
    },
    {
      'id': 4,
      'titulo': 'Reporte Semanal Listo',
      'mensaje': 'Tu resumen de costos de la semana ya está disponible.',
      'hora': 'Ayer',
      'leido': true,
      'tipo': 'reporte',
      'icono': Icons.pie_chart,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notificaciones',
          style: TextStyle(color: Color(0xFF1A1A1A), fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Marcar todo como leído', style: TextStyle(color: Color(0xFFf20d0d))),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _notificaciones.length,
        separatorBuilder: (context, index) => const Divider(height: 24),
        itemBuilder: (context, index) {
          final notif = _notificaciones[index];
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: notif['leido'] ? Colors.grey.shade100 : const Color(0xFFf20d0d).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  notif['icono'],
                  color: notif['leido'] ? Colors.grey : const Color(0xFFf20d0d),
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          notif['titulo'],
                          style: TextStyle(
                            fontWeight: notif['leido'] ? FontWeight.normal : FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        if (!notif['leido'])
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(color: Color(0xFFf20d0d), shape: BoxShape.circle),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notif['mensaje'],
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      notif['hora'],
                      style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
