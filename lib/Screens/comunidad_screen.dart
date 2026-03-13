import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'compras_screen.dart';
import 'reportes_screen.dart';
import 'perfil_screen.dart';
import 'ficha_receta_screen.dart';

class ComunidadScreen extends StatefulWidget {
  const ComunidadScreen({super.key});

  @override
  State<ComunidadScreen> createState() => _ComunidadScreenState();
}

class _ComunidadScreenState extends State<ComunidadScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedNavIndex = 1;

  final List<Map<String, dynamic>> _recetas = [
    {
      'id': 1,
      'titulo': 'Pasta Pesto Casera',
      'autor': '@chef_mario',
      'avatar': 'https://randomuser.me/api/portraits/men/32.jpg',
      'precio': 31.50,
      'peso': 450,
      'etiqueta': 'Nuevo',
      'descripcion': 'Pasta fresca con albahaca, piñones y queso parmesano',
      'tiempo': '25 min',
      'dificultad': 'Media',
      'likes': 1234,
      'comentarios': 89,
      'guardado': false,
      'megusta': false,
      'imagen': 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=400',
    },
    {
      'id': 2,
      'titulo': 'Bowl de Quinoa y Salmón',
      'autor': '@nutri_ana',
      'avatar': 'https://randomuser.me/api/portraits/women/44.jpg',
      'precio': 57.40,
      'peso': 520,
      'etiqueta': 'Destacado',
      'descripcion': 'Quinoa real con salmón grillé, palta y vegetales',
      'tiempo': '35 min',
      'dificultad': 'Alta',
      'likes': 856,
      'comentarios': 42,
      'guardado': false,
      'megusta': false,
      'imagen': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',
    },
    {
      'id': 3,
      'titulo': 'Ensalada Mediterránea',
      'autor': '@foodie_traveler',
      'avatar': 'https://randomuser.me/api/portraits/men/75.jpg',
      'precio': 22.00,
      'peso': 380,
      'etiqueta': '',
      'descripcion': 'Mezcla de lechugas, tomate cherry, aceitunas y queso feta',
      'tiempo': '15 min',
      'dificultad': 'Baja',
      'likes': 2341,
      'comentarios': 156,
      'guardado': false,
      'megusta': false,
      'imagen': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400',
    },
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

  void _toggleGuardado(int id) {
    setState(() {
      final index = _recetas.indexWhere((r) => r['id'] == id);
      if (index != -1) {
        _recetas[index]['guardado'] = !_recetas[index]['guardado'];
      }
    });
  }

  void _toggleMeGusta(int id) {
    setState(() {
      final index = _recetas.indexWhere((r) => r['id'] == id);
      if (index != -1) {
        _recetas[index]['megusta'] = !_recetas[index]['megusta'];
      }
    });
  }

  void _mostrarSelectorFecha(BuildContext context, Map<String, dynamic> receta) {
    DateTime selectedDate = DateTime.now();
    String? selectedTipo;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Añadir a mi plan',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(receta['titulo'], style: const TextStyle(fontSize: 16, color: Color(0xFFe11d48))),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 90)),
                      );
                      if (picked != null) setState(() => selectedDate = picked);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
                          const Icon(Icons.calendar_today, color: Color(0xFFe11d48)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildTipoButton('Desayuno', selectedTipo == 'Desayuno', () => setState(() => selectedTipo = 'Desayuno'))),
                      const SizedBox(width: 8),
                      Expanded(child: _buildTipoButton('Almuerzo', selectedTipo == 'Almuerzo', () => setState(() => selectedTipo = 'Almuerzo'))),
                      const SizedBox(width: 8),
                      Expanded(child: _buildTipoButton('Cena', selectedTipo == 'Cena', () => setState(() => selectedTipo = 'Cena'))),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: selectedTipo == null ? null : () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('✓ ${receta['titulo']} añadida al $selectedTipo del ${selectedDate.day}/${selectedDate.month}'),
                            backgroundColor: const Color(0xFFe11d48),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFe11d48),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Guardar en mi plan'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTipoButton(String texto, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFe11d48) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            texto,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _navegarA(int index) {
    setState(() => _selectedNavIndex = index);
    switch (index) {
      case 0: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardScreen())); break;
      case 1: break;
      case 2: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComprasScreen())); break;
      case 3: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ReportesScreen())); break;
      case 4: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PerfilScreen())); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(color: Color(0xFFF1F5F9), shape: BoxShape.circle),
          child: IconButton(
            icon: const Icon(Icons.account_circle, color: Color(0xFF0f172a)),
            onPressed: () => _navegarA(4),
          ),
        ),
        title: const Text('Comunidad Gastronómica', style: TextStyle(color: Color(0xFF0f172a), fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF0f172a)),
            onPressed: () => showSearch(context: context, delegate: ComunidadSearchDelegate(_recetas)),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFe11d48),
          labelColor: const Color(0xFFe11d48),
          unselectedLabelColor: const Color(0xFF475569),
          tabs: const [Tab(text: 'Para ti'), Tab(text: 'Siguiendo'), Tab(text: 'Tendencias')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildListaRecetas(),
          const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.people_outline, size: 80, color: Colors.grey), SizedBox(height: 16), Text('Sigue a chefs para ver sus recetas')])),
          _buildListaRecetas(tendencias: true),
        ],
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: 80),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFFe11d48),
          child: const Icon(Icons.add_a_photo, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, 'Inicio', 0),
                _buildNavItem(Icons.group, 'Comunidad', 1, isSelected: true),
                _buildNavItem(Icons.shopping_cart_outlined, 'Compras', 2),
                _buildNavItem(Icons.pie_chart_outline, 'Reportes', 3),
                _buildNavItem(Icons.person_outline, 'Perfil', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListaRecetas({bool tendencias = false}) {
    List<Map<String, dynamic>> recetasMostrar = List.from(_recetas);
    
    if (tendencias) {
      recetasMostrar.sort((a, b) => b['likes'].compareTo(a['likes']));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: recetasMostrar.length,
      itemBuilder: (context, index) {
        final r = recetasMostrar[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FichaRecetaScreen())),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: Image.network(r['imagen'], height: 200, width: double.infinity, fit: BoxFit.cover),
                    ),
                  ),
                  if (r['etiqueta'].isNotEmpty)
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: const Color(0xFFe11d48), borderRadius: BorderRadius.circular(6)),
                        child: Text(r['etiqueta'], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900)),
                      ),
                    ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Row(
                      children: [
                        CircleAvatar(radius: 20, backgroundImage: NetworkImage(r['avatar'])),
                        const SizedBox(width: 8),
                        Text(r['autor'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, shadows: [Shadow(blurRadius: 4, color: Colors.black54)])),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(r['titulo'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(r['megusta'] ? Icons.favorite : Icons.favorite_border, color: r['megusta'] ? const Color(0xFFe11d48) : Colors.grey.shade400),
                              onPressed: () => _toggleMeGusta(r['id']),
                            ),
                            IconButton(
                              icon: Icon(r['guardado'] ? Icons.bookmark : Icons.bookmark_border, color: r['guardado'] ? const Color(0xFFe11d48) : Colors.grey.shade400),
                              onPressed: () => _toggleGuardado(r['id']),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(r['descripcion'], style: const TextStyle(color: Colors.grey, fontSize: 14)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                          child: Row(children: [const Icon(Icons.timer, size: 14), const SizedBox(width: 4), Text(r['tiempo'])]),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                          child: Row(children: [Icon(r['dificultad'] == 'Baja' ? Icons.sentiment_satisfied : r['dificultad'] == 'Media' ? Icons.sentiment_neutral : Icons.sentiment_dissatisfied, size: 14), const SizedBox(width: 4), Text(r['dificultad'])]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: const Color(0xFFe11d48).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
                          child: Row(children: [const Icon(Icons.payments, size: 16, color: Color(0xFFe11d48)), const SizedBox(width: 4), Text('Bs. ${r['precio'].toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFe11d48)))]),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(20)),
                          child: Row(children: [const Icon(Icons.monitor_weight, size: 16, color: Colors.grey), const SizedBox(width: 4), Text('${r['peso']}g', style: const TextStyle(fontWeight: FontWeight.bold))]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.favorite, size: 16, color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Text(_formatNumber(r['likes']), style: TextStyle(color: Colors.grey.shade600)),
                        const SizedBox(width: 16),
                        Icon(Icons.comment, size: 16, color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Text(_formatNumber(r['comentarios']), style: TextStyle(color: Colors.grey.shade600)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () => _mostrarSelectorFecha(context, r),
                        icon: const Icon(Icons.add_circle),
                        label: const Text('Añadir a mi plan'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFe11d48),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatNumber(int num) => num >= 1000 ? '${(num / 1000).toStringAsFixed(1)}k' : num.toString();

  Widget _buildNavItem(IconData icono, String label, int index, {bool isSelected = false}) {
    bool selected = isSelected || _selectedNavIndex == index;
    return GestureDetector(
      onTap: () => _navegarA(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, color: selected ? const Color(0xFFe11d48) : Colors.grey.shade400),
          Text(label, style: TextStyle(fontSize: 10, color: selected ? const Color(0xFFe11d48) : Colors.grey.shade400)),
        ],
      ),
    );
  }
}

class ComunidadSearchDelegate extends SearchDelegate {
  final List<Map<String, dynamic>> recetas;
  ComunidadSearchDelegate(this.recetas);

  @override
  List<Widget> buildActions(BuildContext context) => [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];

  @override
  Widget buildLeading(BuildContext context) => IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) {
    final results = recetas.where((r) => r['titulo'].toLowerCase().contains(query.toLowerCase()) || r['autor'].toLowerCase().contains(query.toLowerCase())).toList();
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, i) => ListTile(
        leading: CircleAvatar(backgroundImage: NetworkImage(results[i]['avatar'])),
        title: Text(results[i]['titulo']),
        subtitle: Text(results[i]['autor']),
        trailing: Text('Bs. ${results[i]['precio'].toStringAsFixed(2)}'),
        onTap: () {
          close(context, null);
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FichaRecetaScreen()));
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = recetas.where((r) => r['titulo'].toLowerCase().contains(query.toLowerCase()) || r['autor'].toLowerCase().contains(query.toLowerCase())).toList();
    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, i) => ListTile(
        leading: CircleAvatar(backgroundImage: NetworkImage(suggestions[i]['avatar'])),
        title: Text(suggestions[i]['titulo']),
        subtitle: Text(suggestions[i]['autor']),
        onTap: () {
          query = suggestions[i]['titulo'];
          showResults(context);
        },
      ),
    );
  }
}
