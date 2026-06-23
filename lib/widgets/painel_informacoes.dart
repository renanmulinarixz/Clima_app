import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  const PainelInformacoes({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: Colors.blue[700]),
                const SizedBox(width: 8),
                Text(
                  'Informações Extras',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _infoRow(Icons.water_drop_outlined, 'Umidade', '65%'),
            const SizedBox(height: 12),
            _infoRow(Icons.air, 'Vento', '12 km/h'),
            const SizedBox(height: 12),
            _infoRow(Icons.thermostat, 'Sensação térmica', '30°C'),
            const SizedBox(height: 12),
            _infoRow(Icons.wb_sunny_outlined, 'Nascer do sol', '06:10'),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String valor) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.blue[600]),
        const SizedBox(width: 10),
        Text(
          '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        Text(valor, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
