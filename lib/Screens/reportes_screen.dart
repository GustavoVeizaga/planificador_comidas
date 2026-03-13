import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dashboard_screen.dart';
import 'comunidad_screen.dart';
import 'compras_screen.dart';
import 'perfil_screen.dart';

class ReportesScreen extends StatefulWidget {
  const ReportesScreen({super.key});

  @override
  State<ReportesScreen> createState() => _ReportesScreenState();
}

class _ReportesScreenState extends State<ReportesScreen> {
  int _selectedMonthIndex = 0;
  int _selectedNavIndex = 3;

  final List<Map<String, dynamic>> _meses = [
    {
      'nombre': 'Octubre 2023',
      'total': 1450.00,
      'categorias': {
        'Carnes': 40,
        'Verduras': 25,
        'Abarrotes': 20,
        'Otros': 15,
      },
      'topInsumos': [
        {'nombre': 'Lomo de Res', 'categoria': 'Carnes', 'monto': 480.00},
        {'nombre': 'Aceite Vegetal (5L)', 'categoria': 'Abarrotes', 'monto': 210.00},
        {'nombre': 'Pollo Entero (5u)', 'categoria': 'Carnes', 'monto': 185.00},
        {'nombre': 'Queso Chaqueño', 'categoria': 'Otros', 'monto': 120.00},
        {'nombre': 'Papa Holandesa (Quint)', 'categoria': 'Verduras', 'monto': 95.00},
      ],
    },
    {
      'nombre': 'Septiembre 2023',
      'total': 1320.50,
      'categorias': {
        'Carnes': 38,
        'Verduras': 28,
        'Abarrotes': 22,
        'Otros': 12,
      },
      'topInsumos': [
        {'nombre': 'Pollo Entero', 'categoria': 'Carnes', 'monto': 420.00},
        {'nombre': 'Aceite', 'categoria': 'Abarrotes', 'monto': 190.00},
        {'nombre': 'Lomo de Res', 'categoria': 'Carnes', 'monto': 175.00},
        {'nombre': 'Tomate', 'categoria': 'Verduras', 'monto': 110.00},
        {'nombre': 'Queso', 'categoria': 'Otros', 'monto': 85.00},
      ],
    },
    {
      'nombre': 'Agosto 2023',
      'total': 1250.75,
      'categorias': {
        'Carnes': 35,
        'Verduras': 30,
        'Abarrotes': 25,
        'Otros': 10,
      },
      'topInsumos': [
        {'nombre': 'Res', 'categoria': 'Carnes', 'monto': 380.00},
        {'nombre': 'Arroz', 'categoria': 'Abarrotes', 'monto': 165.00},
        {'nombre': 'Papa', 'categoria': 'Verduras', 'monto': 140.00},
        {'nombre': 'Cerdo', 'categoria': 'Carnes', 'monto': 130.00},
        {'nombre': 'Huevos', 'categoria': 'Abarrotes', 'monto': 75.00},
      ],
    },
  ];

  final Map<String, Color> _coloresCategorias = {
    'Carnes': const Color(0xFFf20d0d),
    'Verduras': const Color(0xFF991b1b),
    'Abarrotes': const Color(0xFFef4444),
    'Otros': const Color(0xFF450a0a),
  };

  void _exportarPDF() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exportar Reporte'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('¿Qué formato deseas exportar?'),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildFormatoButton('PDF', Icons.picture_as_pdf)),
                const SizedBox(width: 8),
                Expanded(child: _buildFormatoButton('Excel', Icons.table_chart)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildFormatoButton('CSV', Icons.data_array)),
                const SizedBox(width: 8),
                Expanded(child: _buildFormatoButton('Imprimir', Icons.print)),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        ],
      ),
    );
  }

  Widget _buildFormatoButton(String formato, IconData icono) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Exportando a $formato...'),
            backgroundColor: const Color(0xFFf20d0d),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey.shade100,
        foregroundColor: const Color(0xFF1E293B),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, color: const Color(0xFFf20d0d)),
          const SizedBox(height: 4),
          Text(formato, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  void _navegarA(int index) {
    setState(() => _selectedNavIndex = index);

    switch (index) {
      case 0:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardScreen()));
        break;
      case 1:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComunidadScreen()));
        break;
      case 2:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComprasScreen()));
        break;
      case 3:
        break;
      case 4:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PerfilScreen()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final mesActual = _meses[_selectedMonthIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFf8f5f5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1E293B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Reporte de Gastos',
          style: TextStyle(color: Color(0xFF1E293B), fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _buildMesSelector('Actual', _meses[0]['nombre'], 0),
                  const SizedBox(width: 8),
                  _buildMesSelector('Anterior', _meses[1]['nombre'], 1),
                  const SizedBox(width: 8),
                  _buildMesSelector('Histórico', _meses[2]['nombre'], 2),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFf20d0d).withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    const Text(
                      'DISTRIBUCIÓN POR CATEGORÍA',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF64748B), letterSpacing: 0.5),
                    ),
                    const SizedBox(height: 24),

                    // 🔴 CORREGIDO: Aquí estaba el error
                    Container(
                      width: 180,
                      height: 180,
                      child: CustomPaint(
                        painter: DonutChartPainter(
                          datos: mesActual['categorias'].values.map<double>((v) => (v as num).toDouble()).toList(),
                          colores: [
                            const Color(0xFFf20d0d),
                            const Color(0xFF991b1b),
                            const Color(0xFFef4444),
                            const Color(0xFF450a0a),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 3,
                      children: mesActual['categorias'].entries.map<Widget>((entry) {
                        return Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: _coloresCategorias[entry.key],
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '${entry.key} (${entry.value}%)',
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF334155)),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFf20d0d), Color(0xFF991b1b)]),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: const Color(0xFFf20d0d).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: Column(
                  children: [
                    const Text('GASTO TOTAL DEL MES', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
                    const SizedBox(height: 8),
                    Text('Bs. ${mesActual['total'].toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.trending_up, color: Color(0xFFf20d0d), size: 24),
                      const SizedBox(width: 8),
                      const Text('Top 5 Insumos Mayor Gasto', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(mesActual['topInsumos'].length, (index) {
                    final insumo = mesActual['topInsumos'][index];
                    return _buildTopInsumo(
                      index + 1,
                      insumo['nombre'],
                      insumo['categoria'],
                      insumo['monto'],
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: _exportarPDF,
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text('Exportar Reporte (PDF)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFf20d0d),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, 'Inicio', 0),
                _buildNavItem(Icons.group_outlined, 'Comunidad', 1),
                _buildNavItem(Icons.shopping_cart_outlined, 'Compras', 2),
                _buildNavItem(Icons.pie_chart, 'Reportes', 3, isSelected: true),
                _buildNavItem(Icons.person_outline, 'Perfil', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMesSelector(String titulo, String mes, int index) {
    bool isSelected = _selectedMonthIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedMonthIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFf20d0d) : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: isSelected ? null : Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            children: [
              Text(titulo, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isSelected ? Colors.white70 : Colors.grey.shade600)),
              Text(mes, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : Colors.grey.shade800)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopInsumo(int posicion, String nombre, String categoria, double monto) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFf20d0d).withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: const Color(0xFFf20d0d).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Center(child: Text('$posicion', style: const TextStyle(color: Color(0xFFf20d0d), fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nombre, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                Text(categoria, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              ],
            ),
          ),
          Text('Bs. ${monto.toStringAsFixed(2)}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFFf20d0d))),
        ],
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
          Icon(icono, color: selected ? const Color(0xFFf20d0d) : Colors.grey.shade400),
          Text(label, style: TextStyle(fontSize: 10, color: selected ? const Color(0xFFf20d0d) : Colors.grey.shade400)),
        ],
      ),
    );
  }
}

// Custom Painter para el gráfico de dona
class DonutChartPainter extends CustomPainter {
  final List<double> datos;
  final List<Color> colores;

  DonutChartPainter({required this.datos, required this.colores});

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final double total = datos.fold(0, (sum, item) => sum + item);

    double startAngle = -90 * (3.14159 / 180);

    for (int i = 0; i < datos.length; i++) {
      final double sweepAngle = (datos[i] / total) * 360 * (3.14159 / 180);

      final paint = Paint()
        ..color = colores[i % colores.length]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 20;

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);

      startAngle += sweepAngle;
    }

    final innerPaint = Paint()..color = Colors.white..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width * 0.3, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}