import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'compras_screen.dart';
import 'comunidad_screen.dart';
import 'perfil_screen.dart';
import 'reportes_screen.dart';

class FichaRecetaScreen extends StatefulWidget {
  const FichaRecetaScreen({super.key});

  @override
  State<FichaRecetaScreen> createState() => _FichaRecetaScreenState();
}

class _FichaRecetaScreenState extends State<FichaRecetaScreen> {
  int _porciones = 4;

  final Map<String, double> _base4 = {
    'Pulpa de res': 500.0,
    'Pan molido': 200.0,
    'Arroz': 250.0,
    'Huevos': 4.0,
    'Papa': 400.0,
  };

  final Map<String, double> _precios = {
    'Pulpa de res': 0.042,
    'Pan molido': 0.018,
    'Arroz': 0.012,
    'Huevos': 2.50,
    'Papa': 0.008,
  };

  double get _costoActual {
    double factor = _porciones / 4.0;
    double total = 0;
    _base4.forEach((nombre, cant) {
      total += (cant * factor) * (_precios[nombre] ?? 0);
    });
    return total;
  }

  void _mostrarSelectorPlan(BuildContext context) {
    DateTime fecha = DateTime.now();
    String? turno;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 20),
              const Text('Añadir al Plan Semanal', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              InkWell(
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: fecha,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 30)),
                  );
                  if (picked != null) setModalState(() => fecha = picked);
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [const Icon(Icons.calendar_today, size: 20, color: Color(0xFFE31B23)), const SizedBox(width: 12), Text('Fecha: ${fecha.day}/${fecha.month}/${fecha.year}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))]),
                      const Icon(Icons.chevron_right, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Align(alignment: Alignment.centerLeft, child: Text('Elegir turno:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
              const SizedBox(height: 12),
              Row(
                children: ['Desayuno', 'Almuerzo', 'Cena'].map((t) => Expanded(
                  child: GestureDetector(
                    onTap: () => setModalState(() => turno = t),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: turno == t ? const Color(0xFFE31B23) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: turno == t ? const Color(0xFFE31B23) : Colors.grey.shade300),
                      ),
                      child: Center(child: Text(t, style: TextStyle(color: turno == t ? Colors.white : Colors.grey.shade700, fontWeight: FontWeight.bold))),
                    ),
                  ),
                )).toList(),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: turno == null ? null : () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('✓ Silpancho añadido al $turno del ${fecha.day}/${fecha.month}'),
                        backgroundColor: Colors.green.shade700,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE31B23),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Guardar en mi Plan', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFFE31B23), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Ficha Técnica Profesional', style: TextStyle(color: Color(0xFF1A1A1A), fontSize: 16, fontWeight: FontWeight.w800)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBSsug6azWnNtLZPzEk169Ket5n9sbkeDIFMuXFLoZVaKnLI4CiPx8l0VXkjeLZg-RCTz90zfWL9oNRCqnyC4ujTRRAOpIVtcNb61J5HCpKvT0gC0plB4fyH4PXuaM84BsLipNw39hpFgx1uq4rayC-JpvImSG0kA5esJ7DQFeCgIur7AQS8_a5fCGEWSkNXNq00zQyCAD7qk7mp5YEJ8DAK9bBz5r83aY6cMfy-6RbvUW6_CcP1sFp6RluoS9_fLN0AyWLRotzfBia',
                  height: 250, width: double.infinity, fit: BoxFit.cover,
                ),
                Container(
                  height: 250,
                  decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)])),
                ),
                const Positioned(
                  bottom: 24, left: 20,
                  child: Text('Silpancho Cochabambino', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                ),
              ],
            ),

            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFE31B23),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: const Color(0xFFE31B23).withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('COSTO DE PRODUCCIÓN TOTAL', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text('Bs. ${_costoActual.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900)),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ReportesScreen())),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(16)),
                      child: const Icon(Icons.analytics, color: Colors.white, size: 30),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade100)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Porciones', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('Gramaje dinámico', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Color(0xFFE31B23), size: 28),
                          onPressed: () => setState(() { if (_porciones > 1) _porciones--; }),
                        ),
                        Text('$_porciones', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline, color: Color(0xFFE31B23), size: 28),
                          onPressed: () => setState(() { _porciones++; }),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            ..._base4.entries.map((e) {
              double factor = _porciones / 4.0;
              double finalCant = e.value * factor;
              String unidad = e.key == 'Huevos' ? 'unid' : 'g';
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade50)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.key, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                    Text('${finalCant.toStringAsFixed(0)} $unidad', style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFFE31B23), fontSize: 16)),
                  ],
                ),
              );
            }).toList(),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ComprasScreen())),
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text('Añadir a Lista de Compras', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE31B23), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: OutlinedButton.icon(
                      onPressed: () => _mostrarSelectorPlan(context),
                      icon: const Icon(Icons.calendar_today),
                      label: const Text('Añadir al Plan Semanal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFE31B23), side: const BorderSide(color: Color(0xFFE31B23), width: 2), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.history),
                          label: const Text('Historial'),
                          style: OutlinedButton.styleFrom(foregroundColor: Colors.grey.shade700, side: BorderSide(color: Colors.grey.shade300), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.edit),
                          label: const Text('Editar'),
                          style: OutlinedButton.styleFrom(foregroundColor: Colors.grey.shade700, side: BorderSide(color: Colors.grey.shade300), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_outlined, 'Inicio', 0, isSelected: false),
              _buildNavItem(Icons.restaurant_menu, 'Recetas', 1, isSelected: true),
              _buildNavItem(Icons.shopping_cart_outlined, 'Compras', 2, isSelected: false),
              _buildNavItem(Icons.group_outlined, 'Comunidad', 3, isSelected: false),
              _buildNavItem(Icons.person_outline, 'Perfil', 4, isSelected: false),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildNavItem(IconData icono, String label, int index, {required bool isSelected}) {
    return GestureDetector(
      onTap: () {
        if (index == 0) Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardScreen()));
        if (index == 2) Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComprasScreen()));
        if (index == 3) Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComunidadScreen()));
        if (index == 4) Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PerfilScreen()));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, color: isSelected ? const Color(0xFFE31B23) : Colors.grey.shade400),
          Text(label, style: TextStyle(fontSize: 10, color: isSelected ? const Color(0xFFE31B23) : Colors.grey.shade400)),
        ],
      ),
    );
  }
}
