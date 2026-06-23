import 'package:flutter/material.dart';

class CidadeClima {
  final String nome;
  final int temperatura;
  final String condicao;
  final IconData icone;
  final Color corIcone;

  const CidadeClima({
    required this.nome,
    required this.temperatura,
    required this.condicao,
    required this.icone,
    required this.corIcone,
  });
}

final List<CidadeClima> listaCidades = [
  CidadeClima(
    nome: 'Belo Horizonte',
    temperatura: 28,
    condicao: 'Ensolarado',
    icone: Icons.wb_sunny,
    corIcone: Colors.orange,
  ),
  CidadeClima(
    nome: 'Curitiba',
    temperatura: 17,
    condicao: 'Chuvoso',
    icone: Icons.umbrella,
    corIcone: Colors.blueGrey,
  ),
  CidadeClima(
    nome: 'São Paulo',
    temperatura: 22,
    condicao: 'Nublado',
    icone: Icons.cloud,
    corIcone: Colors.grey,
  ),
  CidadeClima(
    nome: 'Rio de Janeiro',
    temperatura: 32,
    condicao: 'Quente',
    icone: Icons.thermostat,
    corIcone: Colors.red,
  ),
  CidadeClima(
    nome: 'Manaus',
    temperatura: 35,
    condicao: 'Quente',
    icone: Icons.sunny,
    corIcone: Colors.deepOrange,
  ),
  CidadeClima(
    nome: 'Porto Alegre',
    temperatura: 14,
    condicao: 'Frio',
    icone: Icons.ac_unit,
    corIcone: Colors.lightBlue,
  ),
];
