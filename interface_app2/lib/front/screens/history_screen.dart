import 'package:flutter/material.dart';
import '../widgets/bottom_navigation_bar.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Histórico de Desempenho"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1E1E1E),
              Color(0xFF121212),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Seu Progresso",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // Gráfico de desempenho simulado
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        "Desempenho por Matéria",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildPerformanceRow("Matemática", 0.75),
                      _buildPerformanceRow("Português", 0.6),
                      _buildPerformanceRow("História", 0.9),
                      _buildPerformanceRow("Geografia", 0.5),
                      _buildPerformanceRow("Biologia", 0.8),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Últimas Tentativas",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  children: [
                    _buildHistoryItem("ENEM 2022 - Matemática", "75%", "20/10/2023"),
                    _buildHistoryItem("ENEM 2021 - Português", "60%", "18/10/2023"),
                    _buildHistoryItem("ENEM 2020 - História", "90%", "15/10/2023"),
                    _buildHistoryItem("ENEM 2019 - Geografia", "50%", "12/10/2023"),
                    _buildHistoryItem("ENEM 2018 - Biologia", "80%", "10/10/2023"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar.buildBottomNavBar(context, 2),
    );
  }

  Widget _buildPerformanceRow(String subject, double percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(subject),
          ),
          Expanded(
            flex: 5,
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: Colors.grey[800],
              valueColor: AlwaysStoppedAnimation<Color>(
                percentage > 0.7
                    ? Colors.green
                    : percentage > 0.5
                        ? Colors.orange
                        : Colors.red,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text("${(percentage * 100).toInt()}%"),
          ),
        ],
      )
    );
  }

  Widget _buildHistoryItem(String title, String percentage, String date) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.quiz, color: Color(0xFF03A9F4)),
        title: Text(title),
        subtitle: Text(date),
        trailing: Chip(
          label: Text(percentage,
              style: const TextStyle(fontSize: 12, color: Colors.white)),
          backgroundColor: percentage == "90%"
              ? Colors.green
              : percentage == "75%" || percentage == "80%"
                  ? Colors.orange
                  : Colors.red,
        ),
      ),
    );
  }
}