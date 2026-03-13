import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dashboard_screen.dart';
import 'comunidad_screen.dart';
import 'compras_screen.dart';
import 'reportes_screen.dart';
import 'premium_screen.dart';

class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedNavIndex = 4; // Perfil seleccionado

  // Datos del chef/instituto
  final Map<String, dynamic> _perfilData = {
    'nombre': 'Chef Profesional',
    'instituto': 'Instituto Gastronómico Boliviano',
    'email': 'chef@instituto.bo',
    'membresia': 'Premium',
    'fechaIngreso': 'Enero 2024',
    'recetasCreadas': 24,
    'recetasGuardadas': 156,
    'seguidores': 342,
    'siguiendo': 89,
  };

  // Plan del mes - ENFOQUE PARA INSTITUTOS
  final List<Map<String, dynamic>> _planMes = [
    {
      'semana': 'Semana 1',
      'tema': 'Técnicas Base de la Cocina Boliviana',
      'fecha': '1 - 7 Abril',
      'platos': [
        {'nombre': 'Salteñas Tradicionales', 'tipo': 'Desayuno', 'chef': 'Chef Mario', 'dificultad': 'Media', 'imagen': 'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?w=400'},
        {'nombre': 'Silpancho', 'tipo': 'Almuerzo', 'chef': 'Chef Ana', 'dificultad': 'Media', 'imagen': 'https://images.unsplash.com/photo-1628294895950-9805252327bc?w=400'},
        {'nombre': 'Sopa de Maní', 'tipo': 'Cena', 'chef': 'Chef Carlos', 'dificultad': 'Baja', 'imagen': 'https://images.unsplash.com/photo-1546069901-d5bfd2cbfb4c?w=400'},
      ],
      'objetivos': ['Dominar la masa de salteñas', 'Técnica de apanado perfecto', 'Punto exacto del arroz']
    },
    {
      'semana': 'Semana 2',
      'tema': 'Cocina de Autor Boliviana',
      'fecha': '8 - 14 Abril',
      'platos': [
        {'nombre': 'Pique Macho Gourmet', 'tipo': 'Almuerzo', 'chef': 'Chef Luis', 'dificultad': 'Alta', 'imagen': 'https://images.unsplash.com/photo-1624372635310-01d3c2b7f2b5?w=400'},
        {'nombre': 'Quinoa Real con Salmón', 'tipo': 'Cena', 'chef': 'Chef Claudia', 'dificultad': 'Alta', 'imagen': 'https://images.unsplash.com/photo-1546069901-d5bfd2cbfb4c?w=400'},
        {'nombre': 'Humintas con Queso', 'tipo': 'Desayuno', 'chef': 'Chef Rosa', 'dificultad': 'Media', 'imagen': 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=400'},
      ],
      'objetivos': ['Presentación de platos', 'Maridaje de sabores', 'Técnicas de emplatado']
    },
    {
      'semana': 'Semana 3',
      'tema': 'Pastelería y Repostería',
      'fecha': '15 - 21 Abril',
      'platos': [
        {'nombre': 'Cuñapés', 'tipo': 'Desayuno', 'chef': 'Chef Patricia', 'dificultad': 'Media', 'imagen': 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=400'},
        {'nombre': 'Bizcocho de Achira', 'tipo': 'Merienda', 'chef': 'Chef Jorge', 'dificultad': 'Alta', 'imagen': 'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?w=400'},
        {'nombre': 'Helado de Api', 'tipo': 'Postre', 'chef': 'Chef Maria', 'dificultad': 'Media', 'imagen': 'https://images.unsplash.com/photo-1546069901-d5bfd2cbfb4c?w=400'},
      ],
      'objetivos': ['Fermentación de masas', 'Punto de horneado', 'Técnicas de decoración']
    },
    {
      'semana': 'Semana 4',
      'tema': 'Cocina Internacional con Toque Boliviano',
      'fecha': '22 - 28 Abril',
      'platos': [
        {'nombre': 'Risotto de Quinua', 'tipo': 'Almuerzo', 'chef': 'Chef italiano', 'dificultad': 'Alta', 'imagen': 'https://images.unsplash.com/photo-1624372635310-01d3c2b7f2b5?w=400'},
        {'nombre': 'Sushi Amazónico', 'tipo': 'Cena', 'chef': 'Chef japonés', 'dificultad': 'Alta', 'imagen': 'https://images.unsplash.com/photo-1546069901-d5bfd2cbfb4c?w=400'},
        {'nombre': 'Tacos de Llajua', 'tipo': 'Almuerzo', 'chef': 'Chef mexicano', 'dificultad': 'Media', 'imagen': 'https://images.unsplash.com/photo-1624372635310-01d3c2b7f2b5?w=400'},
      ],
      'objetivos': ['Fusión de técnicas', 'Adaptación de ingredientes', 'Creatividad culinaria']
    },
  ];

  // Logros del instituto/chef
  final List<Map<String, dynamic>> _logros = [
    {'icono': Icons.emoji_events, 'titulo': 'Chef del Mes', 'fecha': 'Marzo 2024', 'color': Colors.amber},
    {'icono': Icons.stars, 'titulo': 'Receta Destacada', 'fecha': 'Silpancho', 'color': Colors.blue},
    {'icono': Icons.school, 'titulo': 'Taller Completado', 'fecha': 'Panadería', 'color': Colors.green},
    {'icono': Icons.people, 'titulo': '100 Seguidores', 'fecha': 'Logro', 'color': Colors.purple},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
        break;
    }
  }

  void _irAPremium() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const PremiumScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f5f5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFFf20d0d)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Mi Perfil Profesional',
          style: TextStyle(color: Color(0xFF1a0a0a), fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Color(0xFFf20d0d)),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Configuración disponible en Premium'), backgroundColor: Color(0xFFf20d0d)),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFf20d0d),
          labelColor: const Color(0xFFf20d0d),
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'Mi Plan'),
            Tab(text: 'Logros'),
            Tab(text: 'Estadísticas'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // MI PLAN - ENFOQUE INSTITUCIONAL
          _buildMiPlan(),

          // LOGROS
          _buildLogros(),

          // ESTADÍSTICAS
          _buildEstadisticas(),
        ],
      ),

      // Bottom Navigation Bar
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
                _buildNavItem(Icons.pie_chart_outline, 'Reportes', 3),
                _buildNavItem(Icons.person, 'Perfil', 4, isSelected: true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMiPlan() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabecera del plan mensual
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFf20d0d), Color(0xFF991b1b)]),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: const Color(0xFFf20d0d).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Plan de Estudios', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                      child: const Text('Abril 2024', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Cocina Boliviana Contemporánea', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('4 semanas • 12 recetas • 8 chefs invitados', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Lista de semanas
          ..._planMes.asMap().entries.map((entry) {
            int index = entry.key;
            var semana = entry.value;
            return Column(
              children: [
                _buildSemanaCard(semana, index == 0),
                if (index < _planMes.length - 1) const SizedBox(height: 16),
              ],
            );
          }),

          const SizedBox(height: 16),

          // Nota institucional
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFf20d0d).withOpacity(0.2)),
            ),
            child: const Row(
              children: [
                Icon(Icons.school, color: Color(0xFFf20d0d), size: 30),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Para Institutos Gastronómicos', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text(
                        'Este plan puede ser adaptado para grupos. Incluye materiales didácticos y evaluaciones.',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Upgrade a Premium
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFf20d0d).withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFf20d0d)),
            ),
            child: Row(
              children: [
                const Icon(Icons.workspace_premium, color: Color(0xFFf20d0d), size: 30),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('¿Quieres más?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const Text('Accede a todos los planes y beneficios', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: _irAPremium,
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFf20d0d)),
                  child: const Text('Premium', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSemanaCard(Map<String, dynamic> semana, bool isFirst) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: ExpansionTile(
        initiallyExpanded: isFirst,
        tilePadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(color: const Color(0xFFf20d0d).withOpacity(0.1), shape: BoxShape.circle),
          child: Center(child: Text(semana['semana'].split(' ')[1], style: const TextStyle(color: Color(0xFFf20d0d), fontWeight: FontWeight.bold, fontSize: 18))),
        ),
        title: Text(semana['semana'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(semana['tema'], style: const TextStyle(color: Color(0xFFf20d0d), fontWeight: FontWeight.w600)),
            Text(semana['fecha'], style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Platos de la semana
                ...semana['platos'].map<Widget>((plato) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          plato['imagen'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 60, height: 60,
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.restaurant, color: Colors.grey),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(plato['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('${plato['tipo']} • ${plato['chef']}', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: plato['dificultad'] == 'Alta'
                              ? Colors.red.shade50
                              : plato['dificultad'] == 'Media'
                              ? Colors.orange.shade50
                              : Colors.green.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          plato['dificultad'],
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: plato['dificultad'] == 'Alta'
                                ? Colors.red
                                : plato['dificultad'] == 'Media'
                                ? Colors.orange
                                : Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),

                const Divider(),

                // Objetivos
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Objetivos de la semana:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 8),
                    ...semana['objetivos'].map<Widget>((objetivo) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Color(0xFFf20d0d), size: 16),
                          const SizedBox(width: 8),
                          Expanded(child: Text(objetivo, style: const TextStyle(fontSize: 12))),
                        ],
                      ),
                    )),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogros() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1,
            ),
            itemCount: _logros.length,
            itemBuilder: (context, index) {
              final logro = _logros[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: logro['color'].withOpacity(0.1), shape: BoxShape.circle),
                      child: Icon(logro['icono'], color: logro['color'], size: 30),
                    ),
                    const SizedBox(height: 8),
                    Text(logro['titulo'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(logro['fecha'], style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 16),

          // Próximos logros
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Próximos logros', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                _buildProximoLogro('Maestro de la Salteña', 'Completa 5 recetas de salteñas', 0.6),
                _buildProximoLogro('Embajador Boliviano', 'Comparte 10 recetas en comunidad', 0.3),
                _buildProximoLogro('Chef Elite', 'Alcanza 500 seguidores', 0.45),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProximoLogro(String titulo, String descripcion, double progreso) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titulo, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    Text(descripcion, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              Text('${(progreso * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progreso,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFf20d0d)),
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  Widget _buildEstadisticas() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Tarjeta de estadísticas generales
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))]),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(_perfilData['recetasCreadas'].toString(), 'Recetas', Icons.menu_book),
                    _buildStatItem(_perfilData['recetasGuardadas'].toString(), 'Guardadas', Icons.bookmark),
                    _buildStatItem(_perfilData['seguidores'].toString(), 'Seguidores', Icons.people),
                  ],
                ),
                const Divider(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(_perfilData['siguiendo'].toString(), 'Siguiendo', Icons.person_add),
                    _buildStatItem('12', 'Cursos', Icons.school),
                    _buildStatItem('4.8', 'Rating', Icons.star),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Gráfico de actividad mensual
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Actividad mensual', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 16),
                SizedBox(
                  height: 150,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildBarra('Ene', 0.7),
                      _buildBarra('Feb', 0.8),
                      _buildBarra('Mar', 0.9),
                      _buildBarra('Abr', 0.6, isActual: true),
                      _buildBarra('May', 0.4),
                      _buildBarra('Jun', 0.3),
                      _buildBarra('Jul', 0.2),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Información del instituto
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                ListTile(
                  leading: const CircleAvatar(backgroundColor: Color(0xFFf20d0d), child: Icon(Icons.school, color: Colors.white)),
                  title: Text(_perfilData['instituto']),
                  subtitle: Text('Miembro desde ${_perfilData['fechaIngreso']}'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.stars, color: Color(0xFFf20d0d)),
                  title: const Text('Membresía'),
                  subtitle: Text(_perfilData['membresia']),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFf20d0d), borderRadius: BorderRadius.circular(20)),
                    child: const Text('ACTIVA', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String valor, String label, IconData icono) {
    return Column(
      children: [
        Icon(icono, color: const Color(0xFFf20d0d), size: 24),
        const SizedBox(height: 4),
        Text(valor, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
      ],
    );
  }

  Widget _buildBarra(String mes, double altura, {bool isActual = false}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: 100 * altura,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isActual ? const Color(0xFFf20d0d) : const Color(0xFFf20d0d).withOpacity(0.3),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              mes,
              style: TextStyle(
                fontSize: 10,
                color: isActual ? const Color(0xFFf20d0d) : Colors.grey.shade600,
                fontWeight: isActual ? FontWeight.bold : FontWeight.normal,
              ),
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
          Icon(icono, color: selected ? const Color(0xFFf20d0d) : Colors.grey.shade400),
          Text(label, style: TextStyle(fontSize: 10, color: selected ? const Color(0xFFf20d0d) : Colors.grey.shade400)),
        ],
      ),
    );
  }
}