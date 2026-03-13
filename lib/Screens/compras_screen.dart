import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dashboard_screen.dart';
import 'comunidad_screen.dart';
import 'reportes_screen.dart';
import 'perfil_screen.dart';
import 'ficha_receta_screen.dart';

class ComprasScreen extends StatefulWidget {
  const ComprasScreen({super.key});

  @override
  State<ComprasScreen> createState() => _ComprasScreenState();
}

class _ComprasScreenState extends State<ComprasScreen> {
  int _selectedNavIndex = 2; // Compras seleccionado
  int _selectedTab = 0; // 0: Lista de Compras, 1: Receta, 2: Costos

  // Estado de los checkboxes
  final Map<String, bool> _checkedItems = {
    'Pulpa de Res': true,
    'Tomate': false,
    'Cebolla Roja': false,
    'Papa Holandesa': false,
    'Pan Molido': false,
    'Arroz Grano Largo': false,
    'Aceite de Girasol': false,
  };

  // Precios de los items
  final Map<String, double> _precios = {
    'Pulpa de Res': 22.00,
    'Tomate': 3.50,
    'Cebolla Roja': 2.50,
    'Papa Holandesa': 6.00,
    'Pan Molido': 4.00,
    'Arroz Grano Largo': 5.00,
    'Aceite de Girasol': 11.00,
  };

  // Cantidades de los items
  final Map<String, String> _cantidades = {
    'Pulpa de Res': '500g',
    'Tomate': '300g',
    'Cebolla Roja': '200g',
    'Papa Holandesa': '1kg',
    'Pan Molido': '250g',
    'Arroz Grano Largo': '500g',
    'Aceite de Girasol': '900ml',
  };

  // Categorías de los items
  final Map<String, String> _categorias = {
    'Pulpa de Res': 'Carnicería',
    'Tomate': 'Verdulería',
    'Cebolla Roja': 'Verdulería',
    'Papa Holandesa': 'Verdulería',
    'Pan Molido': 'Abarrotes',
    'Arroz Grano Largo': 'Abarrotes',
    'Aceite de Girasol': 'Abarrotes',
  };

  // Colores por categoría
  final Map<String, Color> _coloresCategoria = {
    'Carnicería': const Color(0xFF800020),
    'Verdulería': const Color(0xFF2E7D32),
    'Abarrotes': const Color(0xFFB85C00),
  };

  // Iconos por categoría
  final Map<String, IconData> _iconosCategoria = {
    'Carnicería': Icons.restaurant,
    'Verdulería': Icons.eco,
    'Abarrotes': Icons.shopping_basket,
  };

  // Calcular total de items seleccionados
  double get _totalSeleccionado {
    double total = 0;
    _checkedItems.forEach((item, isChecked) {
      if (isChecked) {
        total += _precios[item]!;
      }
    });
    return total;
  }

  // Verificar si todos están seleccionados
  bool get _todosSeleccionados {
    return _checkedItems.values.every((v) => v);
  }

  // Alternar selección de todos los items
  void _toggleAll(bool? value) {
    setState(() {
      _checkedItems.updateAll((key, _) => value ?? false);
    });
  }

  // Generar mensaje para WhatsApp
  String _generarMensajeWhatsApp() {
    StringBuffer mensaje = StringBuffer();
    mensaje.writeln('🛒 *LISTA DE COMPRAS - SILPANCHO COCHABAMBINO*');
    mensaje.writeln('━━━━━━━━━━━━━━━━━━━━━━━');
    mensaje.writeln('');

    // Agrupar por categoría
    Map<String, List<String>> itemsPorCategoria = {};
    _checkedItems.forEach((item, isChecked) {
      if (isChecked) {
        String categoria = _categorias[item]!;
        if (!itemsPorCategoria.containsKey(categoria)) {
          itemsPorCategoria[categoria] = [];
        }
        itemsPorCategoria[categoria]!.add(item);
      }
    });

    if (itemsPorCategoria.isNotEmpty) {
      itemsPorCategoria.forEach((categoria, items) {
        mensaje.writeln('*$categoria:*');
        for (var item in items) {
          mensaje.writeln('  • $item (${_cantidades[item]}) - Bs. ${_precios[item]!.toStringAsFixed(2)}');
        }
        mensaje.writeln('');
      });

      mensaje.writeln('💵 *TOTAL: Bs. ${_totalSeleccionado.toStringAsFixed(2)}*');
    } else {
      mensaje.writeln('No hay items seleccionados');
    }

    mensaje.writeln('');
    mensaje.writeln('━━━━━━━━━━━━━━━━━━━━━━━');
    mensaje.writeln('🍽️ *Rojo Bolivia - Cocina Profesional*');

    return mensaje.toString();
  }

  // Compartir por WhatsApp
  Future<void> _compartirWhatsApp() async {
    if (_totalSeleccionado == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona al menos un item para compartir'),
          backgroundColor: Color(0xFFE31B23),
        ),
      );
      return;
    }

    String mensaje = _generarMensajeWhatsApp();
    String url = 'https://wa.me/?text=${Uri.encodeComponent(mensaje)}';

    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        throw 'No se pudo abrir WhatsApp';
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al abrir WhatsApp: $e'),
          backgroundColor: const Color(0xFFE31B23),
        ),
      );
    }
  }

  void _navegarA(int index) {
    setState(() {
      _selectedNavIndex = index;
    });

    switch (index) {
      case 0: // Inicio
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
        break;
      case 1: // Comunidad
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ComunidadScreen()),
        );
        break;
      case 2: // Compras (actual)
      // Ya estamos aquí
        break;
      case 3: // Reportes
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ReportesScreen()),
        );
        break;
      case 4: // Perfil
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const PerfilScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Agrupar items por categoría
    Map<String, List<String>> itemsPorCategoria = {};
    _checkedItems.keys.forEach((item) {
      String categoria = _categorias[item]!;
      if (!itemsPorCategoria.containsKey(categoria)) {
        itemsPorCategoria[categoria] = [];
      }
      itemsPorCategoria[categoria]!.add(item);
    });

    // Orden de categorías
    List<String> ordenCategorias = ['Carnicería', 'Verdulería', 'Abarrotes'];

    return Scaffold(
      backgroundColor: const Color(0xFFfdfafa),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFFE31B23)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Silpancho Cochabambino',
          style: TextStyle(
            color: Color(0xFF1A1A1A),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Color(0xFFE31B23)),
            onPressed: _compartirWhatsApp,
          ),
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Nuevo Item'),
                    content: const Text('Agrega un nuevo item a la lista'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE31B23),
                        ),
                        child: const Text('Agregar'),
                      ),
                    ],
                  ),
                );
              },
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFFE31B23),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: const Color(0xFFE31B23).withOpacity(0.1),
                ),
              ),
            ),
            child: Row(
              children: [
                _buildTab('Lista de Compras', 0),
                _buildTab('Receta', 1),
                _buildTab('Costos', 2),
              ],
            ),
          ),
        ),
      ),
      body: IndexedStack(
        index: _selectedTab,
        children: [
          // Lista de Compras
          _buildListaCompras(itemsPorCategoria, ordenCategorias),

          // Receta
          _buildReceta(),

          // Costos
          _buildCostos(),
        ],
      ),

      // Total flotante (solo visible en Lista de Compras)
      floatingActionButton: _selectedTab == 0
          ? Container(
        margin: const EdgeInsets.only(bottom: 80),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Botón de WhatsApp
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: FloatingActionButton.extended(
                onPressed: _compartirWhatsApp,
                backgroundColor: const Color(0xFF25D366),
                icon: const Icon(Icons.chat),
                label: const Text(
                  'Compartir por WhatsApp',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // Total
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF800020),
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF800020).withOpacity(0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.payments, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    'Bs. ${_totalSeleccionado.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Colors.grey.shade200),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, 'Inicio', 0),
                _buildNavItem(Icons.group_outlined, 'Comunidad', 1),
                _buildNavItem(Icons.shopping_cart, 'Compras', 2, isSelected: true),
                _buildNavItem(Icons.pie_chart_outline, 'Reportes', 3),
                _buildNavItem(Icons.person_outline, 'Perfil', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String titulo, int index) {
    bool isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? const Color(0xFFE31B23) : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            titulo,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? const Color(0xFFE31B23) : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListaCompras(
      Map<String, List<String>> itemsPorCategoria, List<String> ordenCategorias) {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Selector todos
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFE31B23).withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: _todosSeleccionados,
                      onChanged: _toggleAll,
                      activeColor: const Color(0xFFE31B23),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Seleccionar todos',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE31B23).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_checkedItems.values.where((v) => v).length} seleccionados',
                        style: const TextStyle(
                          color: Color(0xFFE31B23),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Items por categoría
              ...ordenCategorias.map((categoria) {
                List<String> items = itemsPorCategoria[categoria] ?? [];
                if (items.isEmpty) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Título de categoría
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Icon(
                            _iconosCategoria[categoria]!,
                            color: _coloresCategoria[categoria]!,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            categoria,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _coloresCategoria[categoria]!,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Items de la categoría
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFE31B23).withOpacity(0.05),
                        ),
                      ),
                      child: Column(
                        children: items.map((item) {
                          bool isChecked = _checkedItems[item] ?? false;
                          return Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.grey.shade200,
                                ),
                              ),
                            ),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _checkedItems[item] = !isChecked;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    // Checkbox personalizado
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: isChecked
                                            ? _coloresCategoria[categoria]
                                            : Colors.transparent,
                                        border: Border.all(
                                          color: isChecked
                                              ? _coloresCategoria[categoria]!
                                              : _coloresCategoria[categoria]!
                                              .withOpacity(0.3),
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: isChecked
                                          ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      )
                                          : null,
                                    ),

                                    const SizedBox(width: 16),

                                    // Información del item
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Total: ${_cantidades[item]}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Precio
                                    Text(
                                      'Bs. ${_precios[item]!.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: _coloresCategoria[categoria]!,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                );
              }),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReceta() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Silpancho Cochabambino',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Plato tradicional boliviano originario de Cochabamba. '
                        'Consiste en una base de arroz, papa, carne apanada, '
                        'huevo frito y ensalada de tomate y cebolla.',
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  const Text(
                    'Ingredientes:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ..._checkedItems.keys.map((item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.circle, size: 8),
                        const SizedBox(width: 8),
                        Text('$item (${_cantidades[item]})'),
                      ],
                    ),
                  )),
                  const SizedBox(height: 16),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FichaRecetaScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.restaurant_menu),
                      label: const Text('Ver receta completa'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE31B23),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCostos() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Análisis de Costos',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Desglose por categoría
                  ...['Carnicería', 'Verdulería', 'Abarrotes'].map((categoria) {
                    double totalCategoria = 0;
                    _checkedItems.forEach((item, isChecked) {
                      if (_categorias[item] == categoria) {
                        totalCategoria += _precios[item]!;
                      }
                    });

                    if (totalCategoria == 0) return const SizedBox.shrink();

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: _coloresCategoria[categoria]!,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              categoria,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          Text(
                            'Bs. ${totalCategoria.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const Divider(height: 30),

                  // Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'TOTAL',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Bs. ${_totalSeleccionado.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF800020),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Margen sugerido
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE31B23).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info, color: Color(0xFFE31B23)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Margen sugerido: 30% (PVP: Bs. ${(_totalSeleccionado * 1.3).toStringAsFixed(2)})',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFFE31B23),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icono, String label, int index,
      {bool isSelected = false}) {
    bool selected = isSelected || _selectedNavIndex == index;
    return GestureDetector(
      onTap: () => _navegarA(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icono,
            color: selected ? const Color(0xFFE31B23) : Colors.grey.shade400,
            size: 24,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              color: selected ? const Color(0xFFE31B23) : Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}