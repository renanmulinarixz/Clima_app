import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidade.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  static const List<String> _categorias = [
    'Ensolarado',
    'Chuvoso',
    'Frio',
    'Quente',
    'Nublado',
    'Vento Forte',
  ];

  String _tipoDispositivo(double largura) {
    if (largura < 600) return 'Celular';
    if (largura < 900) return 'Tablet';
    return 'Desktop';
  }

  int _colunas(double largura) {
    if (largura < 600) return 1;
    if (largura < 900) return 2;
    return 3;
  }

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;
    final tipo = _tipoDispositivo(largura);
    final colunas = _colunas(largura);
    final ehCelular = tipo == 'Celular';
    final ehTablet = tipo == 'Tablet';
    final ehDesktop = tipo == 'Desktop';

    // Regra 1: celular exibe apenas 4 cidades
    final cidadesExibidas = ehCelular
        ? listaCidades.take(4).toList()
        : listaCidades;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Banner Principal ──────────────────────────────────────────
              AspectRatio(
                aspectRatio: ehCelular ? 2.5 : 4.5,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue[700]!, Colors.blue[400]!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          '☀️ Clima Agora',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Confira as condições do tempo em diversas cidades.',
                          style: TextStyle(fontSize: 16, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ── Regra 2: Largura e dispositivo ───────────────────────────
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.devices, size: 18, color: Colors.blue[700]),
                    const SizedBox(width: 8),
                    Text(
                      'Largura atual: ${largura.toStringAsFixed(0)} px  •  Dispositivo: $tipo',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.blue[800],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ── Regra 3: mensagem extra no Desktop ────────────────────────
              if (ehDesktop) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green[300]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.public, color: Colors.green[700]),
                      const SizedBox(width: 10),
                      Text(
                        '🌎 Dados climáticos atualizados em tempo real.',
                        style: TextStyle(
                          color: Colors.green[800],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // ── Categorias (Wrap) ─────────────────────────────────────────
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categorias.map((cat) {
                  return Chip(
                    label: Text(cat),
                    backgroundColor: Colors.blue[100],
                    labelStyle: TextStyle(
                      color: Colors.blue[800],
                      fontWeight: FontWeight.w600,
                    ),
                    side: BorderSide.none,
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              // ── Regra 4: botão "7 dias" apenas no Tablet ─────────────────
              if (ehTablet) ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.calendar_today),
                    label: const Text('Ver previsão para 7 dias'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // ── Layout principal: cidades + painel ────────────────────────
              if (ehDesktop)
                // Desktop: lado a lado com Expanded
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: AreaCidades(
                        cidades: cidadesExibidas,
                        colunas: colunas,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      flex: 1,
                      child: PainelInformacoes(),
                    ),
                  ],
                )
              else
                // Celular / Tablet: empilhados
                Column(
                  children: [
                    AreaCidades(
                      cidades: cidadesExibidas,
                      colunas: colunas,
                    ),
                    const SizedBox(height: 20),
                    const PainelInformacoes(),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
