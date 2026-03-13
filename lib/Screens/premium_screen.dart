import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'comunidad_screen.dart';
import 'compras_screen.dart';
import 'reportes_screen.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  int _selectedPlan = 1; // 0: Mensual, 1: Anual
  int _selectedNavIndex = 4; // Perfil seleccionado (Premium desde perfil)

  final List<Map<String, dynamic>> _beneficios = [
    {
      'icono': Icons.smart_display,
      'titulo': 'Videos de preparación pro',
      'descripcion': 'Aprende técnicas con videos en alta definición en Comunidad',
    },
    {
      'icono': Icons.public,
      'titulo': 'Recetas internacionales',
      'descripcion': 'Accede a platos exclusivos de chefs de todo el mundo',
    },
    {
      'icono': Icons.description,
      'titulo': 'Fichas técnicas ilimitadas',
      'descripcion': 'Crea y almacena todas tus recetas',
    },
    {
      'icono': Icons.picture_as_pdf,
      'titulo': 'Exportación de reportes PDF pro',
      'descripcion': 'Formatos listos para imprimir',
    },
    {
      'icono': Icons.bar_chart,
      'titulo': 'Precios de mercados mayoristas',
      'descripcion': 'Información en tiempo real (Bolivia)',
    },
  ];

  void _seleccionarPlan(int index) {
    setState(() {
      _selectedPlan = index;
    });
  }

  void _comprarPremium() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar suscripción'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _selectedPlan == 0
                  ? 'Plan Mensual - Bs. 35/mes'
                  : 'Plan Anual - Bs. 350/año (Ahorras 15%)',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Beneficios incluidos:', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            const Text('• Videos de preparación pro'),
            const Text('• Recetas internacionales'),
            const Text('• Fichas técnicas ilimitadas'),
            const Text('• Exportación PDF pro'),
            const Text('• Precios mayoristas'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('¡Gracias por tu suscripción!'),
                  content: const Text('Ahora eres miembro Premium. Disfruta de todos los beneficios exclusivos.'),
                  actions: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context); // Volver atrás
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFf20d0d)),
                      child: const Text('Comenzar'),
                    ),
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFf20d0d)),
            child: const Text('Confirmar pago'),
          ),
        ],
      ),
    );
  }

  void _mostrarAyuda() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ayuda'),
        content: const Text(
            '¿Necesitas ayuda con tu suscripción?\n\n'
                'Contacta a soporte:\n'
                '📧 soporte@rojabolivia.bo\n'
                '📞 +591 12345678'
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _navegarA(int index) {
    setState(() {
      _selectedNavIndex = index;
    });

    switch (index) {
      case 0: // Inicio
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardScreen()));
        break;
      case 1: // Comunidad
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComunidadScreen()));
        break;
      case 2: // Compras
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComprasScreen()));
        break;
      case 3: // Reportes
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ReportesScreen()));
        break;
      case 4: // Perfil (actual)
      // Ya estamos aquí
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a0a0a), // background-dark
      appBar: AppBar(
        backgroundColor: const Color(0xFF1a0a0a),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Chef Premium',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.white),
            onPressed: _mostrarAyuda,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Contenido principal
          SingleChildScrollView(
            child: Column(
              children: [
                // Imagen de cabecera
                Container(
                  height: 280,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuBp0CJObcpR31LB8d5JCCMesD1f6RIoSS2mGxEjpMD-qOlfHnxsHGIkRnErYAnlS4XXhL8cGnv2-eZqJupFWmobbvmIeNZyVLEA1QxM8k4PNGZ2cGWQDj_KI32iROo8RQp9rkiyUTu9b9JI2GQ8JK7ZG8Vy9kByYwmAStoCcJJdfwfOyxu2aGPlCZ_oKRDhDznvcL2IsNYEcHBKq6jaIaBOaJtzcmFCXLLirYdp5pUFjgSQaQwTJL-HL19cM2YYriiKHaPgrb7I9UUt'
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, const Color(0xFF1a0a0a).withValues(alpha: 0.4), const Color(0xFF1a0a0a)],
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.star, color: Color(0xFFd4af37), size: 20),
                              Icon(Icons.star, color: Color(0xFFd4af37), size: 20),
                              Icon(Icons.star, color: Color(0xFFd4af37), size: 20),
                              Icon(Icons.star, color: Color(0xFFd4af37), size: 20),
                              Icon(Icons.star, color: Color(0xFFd4af37), size: 20),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text(
                            'MEMBRESÍA ELITE',
                            style: TextStyle(color: Color(0xFFd4af37), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Sube de nivel tu cocina',
                            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Beneficios Exclusivos
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Beneficios Exclusivos', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ),

                const SizedBox(height: 12),

                // Lista de beneficios
                ..._beneficios.map((beneficio) => _buildBeneficio(beneficio)),

                const SizedBox(height: 24),

                // Planes
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Planes disponibles', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ),

                const SizedBox(height: 16),

                // Plan Mensual
                _buildPlanCard(
                  titulo: 'Plan Mensual',
                  descripcion: 'Cancela en cualquier momento',
                  precio: 'Bs. 35',
                  isSelected: _selectedPlan == 0,
                  onTap: () => _seleccionarPlan(0),
                ),

                const SizedBox(height: 12),

                // Plan Anual (destacado)
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _buildPlanCard(
                      titulo: 'Plan Anual',
                      descripcion: 'Pago único por 12 meses',
                      precio: 'Bs. 350',
                      precioTachado: 'Bs. 420',
                      isSelected: _selectedPlan == 1,
                      onTap: () => _seleccionarPlan(1),
                      isAnual: true,
                    ),
                    Positioned(
                      top: -10,
                      right: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFd4af37),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'AHORRA 15%',
                          style: TextStyle(color: Color(0xFF1a0a0a), fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 100), // Espacio para el botón fijo
              ],
            ),
          ),

          // Botón fijo inferior
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1a0a0a).withValues(alpha: 0.95),
                border: Border(top: BorderSide(color: const Color(0xFFf20d0d).withValues(alpha: 0.2))),
              ),
              child: Column(
                children: [
                  // Botón Ser Premium
                  Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFf20d0d), Color(0xFFff5050)]),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: const Color(0xFFf20d0d).withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: ElevatedButton(
                      onPressed: _comprarPremium,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.workspace_premium, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Ser Premium Ahora', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Al suscribirte aceptas los Términos y Condiciones y la Política de Privacidad.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF94A3B8), fontSize: 10),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1a0a0a),
          border: Border(top: BorderSide(color: const Color(0xFFf20d0d).withValues(alpha: 0.2))),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, 'Inicio', 0),
                _buildNavItem(Icons.group_outlined, 'Comunidad', 1),
                _buildNavItem(Icons.shopping_cart_outlined, 'Compras', 2),
                _buildNavItem(Icons.pie_chart_outline, 'Reportes', 3),
                _buildNavItem(Icons.person, 'Perfil', 4, isSelected: true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBeneficio(Map<String, dynamic> beneficio) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1a0a0a).withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFf20d0d).withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFf20d0d).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(beneficio['icono'], color: const Color(0xFFf20d0d), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(beneficio['titulo'], style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(beneficio['descripcion'], style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Color(0xFFf20d0d), size: 22),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String titulo,
    required String descripcion,
    required String precio,
    String? precioTachado,
    required bool isSelected,
    required VoidCallback onTap,
    bool isAnual = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFf20d0d).withValues(alpha: 0.1) : Colors.transparent,
          border: Border.all(
            color: isSelected ? const Color(0xFFf20d0d) : (isAnual ? const Color(0xFFf20d0d).withValues(alpha: 0.3) : Colors.grey.shade800),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // Radio button personalizado
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? const Color(0xFFf20d0d) : Colors.grey.shade600, width: 2),
              ),
              child: isSelected
                  ? Center(child: Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFFf20d0d), shape: BoxShape.circle)))
                  : null,
            ),
            const SizedBox(width: 12),

            // Información del plan
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titulo, style: TextStyle(color: isSelected ? Colors.white : Colors.grey.shade300, fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(descripcion, style: TextStyle(color: isSelected ? Colors.white70 : Colors.grey.shade500, fontSize: 12)),
                ],
              ),
            ),

            // Precio
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(precio, style: TextStyle(color: isSelected ? Colors.white : Colors.grey.shade300, fontSize: 18, fontWeight: FontWeight.bold)),
                if (precioTachado != null)
                  Text(precioTachado, style: TextStyle(color: Colors.grey.shade600, fontSize: 12, decoration: TextDecoration.lineThrough)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icono, String label, int index, {bool isSelected = false}) {
    bool selected = isSelected || _selectedNavIndex == index;
    return GestureDetector(
      onTap: () => _navegarA(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, color: selected ? const Color(0xFFf20d0d) : Colors.grey.shade600),
          Text(label, style: TextStyle(fontSize: 10, color: selected ? const Color(0xFFf20d0d) : Colors.grey.shade600)),
        ],
      ),
    );
  }
}
