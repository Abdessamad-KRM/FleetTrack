import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final Function(int) onItemSelected;

  const AppDrawer({super.key, required this.onItemSelected});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF0F172A),
      child: Column(
        children: [
          const SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.directions_car, color: Color(0xFFF9A826)),
                ),
                const SizedBox(width: 12),
                const Text(
                  'FleetTrack',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFF9A826), width: 2),
                  ),
                  child: const Center(
                    child: Text(
                      'AB',
                      style: TextStyle(
                        color: Color(0xFFF9A826),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ahmed Benali',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'MAT-00142',
                      style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'En ligne',
                      style: TextStyle(color: Color(0xFF10B981), fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          _buildDrawerItem(
            icon: Icons.home_outlined,
            title: 'Accueil',
            isSelected: true,
            onTap: () {
              Navigator.pop(context);
              onItemSelected(0);
            },
          ),

          _buildDrawerItem(
            icon: Icons.route_outlined,
            title: 'Mes trajets',
            isSelected: false,
            onTap: () {
              Navigator.pop(context);
              onItemSelected(1);
            },
          ),
          _buildDrawerItem(
            icon: Icons.person_outline,
            title: 'Mon Profil',
            isSelected: false,
            onTap: () {
              Navigator.pop(context);
              onItemSelected(2);
            },
          ),
          _buildDrawerItem(
            icon: Icons.settings_outlined,
            title: 'Paramètres',
            isSelected: false,
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          const Divider(color: Colors.white12, indent: 20, endIndent: 20),
          _buildDrawerItem(
            icon: Icons.logout,
            title: 'Déconnexion',
            isSelected: false,
            iconColor: Colors.redAccent,
            textColor: Colors.redAccent,
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'v1.0.0',
            style: TextStyle(color: Colors.white24, fontSize: 12),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
    Color? iconColor,
    Color? textColor,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: iconColor ?? (isSelected ? const Color(0xFFF9A826) : Colors.white70),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: textColor ?? (isSelected ? const Color(0xFFF9A826) : Colors.white),
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: const Color(0xFF1E293B).withOpacity(0.5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      onTap: onTap,
    );
  }
}
