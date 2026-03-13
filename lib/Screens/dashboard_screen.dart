import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'ficha_receta_screen.dart';
import 'comunidad_screen.dart';
import 'compras_screen.dart';
import 'reportes_screen.dart';
import 'perfil_screen.dart';
import 'notificaciones_screen.dart';
import 'premium_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  DateTime _selectedDate = DateTime.now();
  int _selectedNavIndex = 0;

  // MENÚ VARIADO POR DÍA
  final Map<int, Map<String, Map<String, dynamic>>> _menuSemanal = {
    1: { // Lunes
      'desayuno': {'nombre': 'Salteñas', 'desc': 'De res, caldosas', 'img': 'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?w=400'},
      'almuerzo': {'nombre': 'Silpancho', 'desc': 'Carne fina y arroz', 'img': 'https://images.unsplash.com/photo-1628294895950-9805252327bc?w=400'},
      'cena': {'nombre': 'Sopa de Maní', 'desc': 'Con papitas al hilo', 'img': 'https://images.unsplash.com/photo-1546069901-d5bfd2cbfb4c?w=400'},
    },
    2: { // Martes
      'desayuno': {'nombre': 'Humintas', 'desc': 'Al horno con queso', 'img': 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=400'},
      'almuerzo': {'nombre': 'Pique Macho', 'desc': 'Res y salchicha', 'img': 'https://images.unsplash.com/photo-1624372635310-01d3c2b7f2b5?w=400'},
      'cena': {'nombre': 'Api con Pastel', 'desc': 'Tradicional morado', 'img': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400'},
    },
    3: { // Miércoles
      'desayuno': {'nombre': 'Cuñapé', 'desc': 'Pan de yuca y queso', 'img': 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=400'},
      'almuerzo': {'nombre': 'Majadito', 'desc': 'Con charque y plátano', 'img': 'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?w=400'},
      'cena': {'nombre': 'Sajta Pollo', 'desc': 'Ají amarillo tradicional', 'img': 'https://images.unsplash.com/photo-1628294895950-9805252327bc?w=400'},
    },
    4: { // Jueves
      'desayuno': {'nombre': 'Tucumanas', 'desc': 'Con muchas salsas', 'img': 'https://images.unsplash.com/photo-1546069901-d5bfd2cbfb4c?w=400'},
      'almuerzo': {'nombre': 'Fricasé', 'desc': 'Cerdo picante y mote', 'img': 'https://images.unsplash.com/photo-1624372635310-01d3c2b7f2b5?w=400'},
      'cena': {'nombre': 'Falso Conejo', 'desc': 'Carne apanada en salsa', 'img': 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=400'},
    },
    5: { // Viernes
      'desayuno': {'nombre': 'Marraqueta', 'desc': 'Con queso caliente', 'img': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400'},
      'almuerzo': {'nombre': 'Chairo', 'desc': 'Sopa paceña de chuño', 'img': 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=400'},
      'cena': {'nombre': 'Saice', 'desc': 'Carne molida y fideo', 'img': 'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?w=400'},
    },
    6: { // Sábado
      'desayuno': {'nombre': 'Salteña Pollo', 'desc': 'Sabor suave y dulce', 'img': 'https://images.unsplash.com/photo-1628294895950-9805252327bc?w=400'},
      'almuerzo': {'nombre': 'Picana', 'desc': 'Caldo especial navideño', 'img': 'https://images.unsplash.com/photo-1546069901-d5bfd2cbfb4c?w=400'},
      'cena': {'nombre': 'Sopa Fideo', 'desc': 'Con verduras y carne', 'img': 'https://images.unsplash.com/photo-1624372635310-01d3c2b7f2b5?w=400'},
    },
    7: { // Domingo
      'desayuno': {'nombre': 'Pasteles', 'desc': 'Fritos con queso', 'img': 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=400'},
      'almuerzo': {'nombre': 'Lechón', 'desc': 'Cerdo asado crujiente', 'img': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400'},
      'cena': {'nombre': 'Anticuchos', 'desc': 'Corazón a la parrilla', 'img': 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=400'},
    },
  };

  void _abrirSelectorFecha() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(data: Theme.of(context).copyWith(colorScheme: const ColorScheme.light(primary: Color(0xFF8a0808))), child: child!),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _navegarA(int index) {
    setState(() => _selectedNavIndex = index);
    switch (index) {
      case 1: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComunidadScreen())); break;
      case 2: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComprasScreen())); break;
      case 3: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ReportesScreen())); break;
      case 4: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PerfilScreen())); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final menuHoy = _menuSemanal[_selectedDate.weekday] ?? _menuSemanal[1]!;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFfdfaf7),
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.menu, color: Color(0xFF8a0808), size: 28), onPressed: () => _scaffoldKey.currentState?.openDrawer()),
        title: const Text('Rojo Bolivia', style: TextStyle(color: Color(0xFF8a0808), fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFFf20d0d)), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificacionesScreen())))],
      ),
      drawer: _buildDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('¡Buen día, Chef!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              Text('Agenda para el ${DateFormat('dd MMMM yyyy', 'es').format(_selectedDate)}', style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 24),
              _buildCalendario(),
              const SizedBox(height: 30),
              const Text('VARIEDAD GASTRONÓMICA DE HOY', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1, color: Colors.grey)),
              const SizedBox(height: 16),
              _buildComidaCard(tipo: 'Desayuno', hora: '08:00 AM', color: const Color(0xFF8a0808), comida: menuHoy['desayuno']!),
              _buildComidaCard(tipo: 'Almuerzo', hora: '12:30 PM', color: const Color(0xFFf20d0d), comida: menuHoy['almuerzo']!),
              _buildComidaCard(tipo: 'Cena', hora: '19:30 PM', color: const Color(0xFF8a0808), comida: menuHoy['cena']!),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildCalendario() {
    List<DateTime> dias = List.generate(7, (i) => _selectedDate.add(Duration(days: i - _selectedDate.weekday + 1)));
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFf5f0f0))),
      child: Column(
        children: [
          GestureDetector(onTap: _abrirSelectorFecha, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(DateFormat('MMMM yyyy', 'es').format(_selectedDate).toUpperCase(), style: const TextStyle(color: Color(0xFF8a0808), fontWeight: FontWeight.bold)), const Icon(Icons.calendar_month, color: Color(0xFF8a0808))])),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: dias.map((d) {
            bool sel = d.day == _selectedDate.day && d.month == _selectedDate.month;
            return GestureDetector(onTap: () => setState(() => _selectedDate = d), child: Column(children: [Text(DateFormat('E', 'es').format(d).substring(0, 1), style: TextStyle(color: sel ? const Color(0xFFf20d0d) : Colors.grey, fontWeight: sel ? FontWeight.bold : FontWeight.normal)), const SizedBox(height: 4), Container(width: 40, height: 40, decoration: BoxDecoration(color: sel ? const Color(0xFFf20d0d) : Colors.transparent, shape: BoxShape.circle), child: Center(child: Text('${d.day}', style: TextStyle(color: sel ? Colors.white : Colors.black, fontWeight: sel ? FontWeight.bold : FontWeight.normal))))]));
          }).toList()),
        ],
      ),
    );
  }

  Widget _buildComidaCard({required String tipo, required String hora, required Color color, required Map<String, dynamic> comida}) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FichaRecetaScreen())),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border(left: BorderSide(color: color, width: 4))),
        child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Text(tipo, style: TextStyle(color: color, fontWeight: FontWeight.bold)), const SizedBox(width: 8), const Text('•', style: TextStyle(color: Colors.grey)), const SizedBox(width: 8), Text(hora, style: const TextStyle(color: Colors.grey))]), const SizedBox(height: 8), Text(comida['nombre'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text(comida['desc'], style: const TextStyle(color: Colors.grey)), const SizedBox(height: 12), Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: const Color(0xFFf5f0f0), borderRadius: BorderRadius.circular(20)), child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.restaurant_menu, color: Color(0xFF8a0808), size: 16), SizedBox(width: 4), Text('Ver Receta', style: TextStyle(color: Color(0xFF8a0808)))]))])), const SizedBox(width: 12), ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.network(comida['img'], width: 100, height: 100, fit: BoxFit.cover))]),
      ),
    );
  }

  Widget _buildDrawer() => Drawer(child: ListView(padding: EdgeInsets.zero, children: [const DrawerHeader(decoration: BoxDecoration(color: Color(0xFF8a0808)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [CircleAvatar(radius: 30, backgroundColor: Colors.white, child: Icon(Icons.person, size: 40, color: Color(0xFF8a0808))), SizedBox(height: 10), Text('Chef Profesional', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))])), ListTile(leading: const Icon(Icons.person_outline), title: const Text('Mi Perfil'), onTap: () => _navegarA(4)), ListTile(leading: const Icon(Icons.restaurant_menu), title: const Text('Mis Recetas'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FichaRecetaScreen()))), ListTile(leading: const Icon(Icons.workspace_premium, color: Color(0xFFd4af37)), title: const Text('Chef Premium'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PremiumScreen())))]));

  Widget _buildBottomNav() => BottomNavigationBar(currentIndex: _selectedNavIndex, onTap: _navegarA, selectedItemColor: const Color(0xFFf20d0d), unselectedItemColor: Colors.grey, showUnselectedLabels: true, type: BottomNavigationBarType.fixed, items: const [BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'), BottomNavigationBarItem(icon: Icon(Icons.group_outlined), label: 'Comunidad'), BottomNavigationBarItem(icon: Icon(Icons.shopping_basket_outlined), label: 'Compras'), BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline), label: 'Reportes'), BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil')]);
}
