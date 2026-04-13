import 'package:flutter/material.dart';

void main() {
  runApp(const OnpeApp());
}

class OnpeApp extends StatelessWidget {
  const OnpeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ONPE UI',
      theme: ThemeData(
        primaryColor: const Color(0xFF0B2A4A),
        scaffoldBackgroundColor: const Color(0xFFF2F2F2),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B2A4A),
        title: const Text('PRESENTACIÓN DE RESULTADOS'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTabs(),
            _buildResumen(),
            _buildTablaResultados(),
            _buildAvance(),
            _buildParticipacion(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          TabItem(title: 'PRESIDENCIAL', active: true),
          TabItem(title: 'CONGRESALES'),
          TabItem(title: 'PARLAMENTO ANDINO'),
          TabItem(title: 'ACTAS'),
        ],
      ),
    );
  }

  Widget _buildResumen() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('RESUMEN GENERAL DE ELECCIONES PRESIDENCIALES',
              style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text('ACTAS PROCESADAS: 100%'),
          Text('ACTAS CONTABILIZADAS: 100%'),
        ],
      ),
    );
  }

  Widget _buildTablaResultados() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _tableHeader(),
          _tableRow('FUERZA POPULAR', '6,115,073', '39.86'),
          _tableRow('FRENTE AMPLIO', '2,874,940', '18.74'),
          _tableRow('ACCIÓN POPULAR', '1,069,360', '6.97'),
        ],
      ),
    );
  }

  Widget _tableHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text('ORGANIZACIÓN POLÍTICA')),
        Text('TOTAL'),
        Text('%'),
      ],
    );
  }

  Widget _tableRow(String name, String total, String percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(name)),
          Text(total),
          Text(percent),
        ],
      ),
    );
  }

  Widget _buildAvance() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('AVANCE DE ESCRUTINIO',
              style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text('TOTAL ACTAS: 77,307 (100%)'),
          Text('PROCESADAS: 100%'),
        ],
      ),
    );
  }

  Widget _buildParticipacion() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('PARTICIPACIÓN CIUDADANA',
              style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text('ELECTORES: 22,901,954'),
          Text('VOTARON: 18,734,130'),
          Text('PARTICIPACIÓN: 81.80%'),
        ],
      ),
    );
  }
}

class TabItem extends StatelessWidget {
  final String title;
  final bool active;

  const TabItem({super.key, required this.title, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: active ? const Color(0xFF0B2A4A) : Colors.grey,
          ),
        ),
        if (active)
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 40,
            color: Colors.red,
          )
      ],
    );
  }
}