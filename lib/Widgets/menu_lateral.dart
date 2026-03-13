import 'package:flutter/material.dart';
import '../screens/perfil_screen.dart';
import '../screens/premium_screen.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFFE31B23)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Color(0xFFE31B23)),
                ),
                SizedBox(height: 10),
                Text('Chef Profesional', style: TextStyle(color: Colors.white, fontSize: 18)),
                Text('chef@instituto.bo', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFFE31B23)),
            title: const Text('Perfil'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const PerfilScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite, color: Color(0xFFE31B23)),
            title: const Text('Favoritos'),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Próximamente')));
            },
          ),
          ListTile(
            leading: const Icon(Icons.workspace_premium, color: Color(0xFFE31B23)),
            title: const Text('Chef Premium'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const PremiumScreen()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings, color: Color(0xFFE31B23)),
            title: const Text('Configuración'),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Próximamente')));
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Color(0xFFE31B23)),
            title: const Text('Cerrar Sesión'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
    );
  }
}