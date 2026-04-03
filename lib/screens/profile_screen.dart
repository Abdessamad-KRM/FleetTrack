import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F172A),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back, color: Colors.white),
                    const SizedBox(width: 16),
                    const Text(
                      'Profil',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Avatar
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFF9A826), width: 2),
                  color: const Color(0xFF1E293B),
                ),
                child: const Center(
                  child: Text(
                    'AB',
                    style: TextStyle(
                      color: Color(0xFFF9A826),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              const Text(
                'Ahmed Benali',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              
              const SizedBox(height: 8),
              
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white12),
                ),
                child: const Text('MAT-00142', style: TextStyle(color: Colors.white70)),
              ),
              
              const SizedBox(height: 12),
              
              Row(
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
                  const Text('Compte actif', style: TextStyle(color: Color(0xFF10B981))),
                ],
              ),
              
              const SizedBox(height: 30),
              
              // Stats
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    _buildStatItem('42', 'Trajets', true),
                    _buildStatItem('724 km', 'Distance', true),
                    _buildStatItem('38h', 'Conduite', false),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Info Section
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('INFORMATIONS', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ),
              
              const SizedBox(height: 8),
              
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _buildInfoRow(Icons.email_outlined, 'Email', 'ahmed.benali@company.ma'),
                    const Divider(color: Colors.white12, height: 1, indent: 50),
                    _buildInfoRow(Icons.phone_outlined, 'Téléphone', '+212 6 12 34 56 78'),
                    const Divider(color: Colors.white12, height: 1, indent: 50),
                    _buildInfoRow(Icons.badge_outlined, 'Matricule', 'MAT-00142'),
                    const Divider(color: Colors.white12, height: 1, indent: 50),
                    _buildInfoRow(Icons.calendar_today_outlined, 'Date d\'embauche', '15 janvier 2024'),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              

              
              const SizedBox(height: 100), // Spacing for bottom nav bar
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, bool showDivider) {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                  value,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFF9A826)),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(fontSize: 12, color: Colors.white54),
                ),
              ],
            ),
          ),
          if (showDivider)
            Container(
              height: 40,
              width: 1,
              color: Colors.white12,
            )
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.white54, size: 20),
          const SizedBox(width: 16),
          Text(label, style: const TextStyle(color: Colors.white70)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
