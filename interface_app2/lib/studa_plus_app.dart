import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

// Definindo o tema do aplicativo com cores mais vibrantes
final ThemeData appTheme = ThemeData.dark().copyWith(
  scaffoldBackgroundColor: const Color(0xFF121212),
  primaryColor: const Color(0xFF4CAF50),
  colorScheme: ColorScheme.dark(
    primary: const Color(0xFF4CAF50),
    secondary: const Color(0xFF03A9F4),
    surface: const Color(0xFF1E1E1E),
    background: const Color(0xFF121212),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Colors.white,
    onBackground: Colors.white,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    elevation: 2,
    centerTitle: true,
    iconTheme: IconThemeData(color: Colors.white),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF03A9F4),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      shadowColor: Colors.black.withOpacity(0.5),
      elevation: 4,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF1E1E1E),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: BorderSide.none,
    ),
    labelStyle: const TextStyle(color: Colors.white70),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  ),
  cardTheme: CardTheme(
    color: const Color(0xFF1E1E1E),
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0),
    ),
    margin: const EdgeInsets.symmetric(vertical: 8),
  ),
  textTheme: const TextTheme(
    headlineMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      color: Colors.white70,
    ),
  ),
);

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Studa+',
      theme: appTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/questions': (context) => const QuestionsScreen(),
        '/history': (context) => const HistoryScreen(),
        '/suggestions': (context) => const SuggestionsScreen(),
      },
    );
  }
}

// -------------------- Telas Aprimoradas --------------------

// Tela de Login/Cadastro
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo ou Título do App
              const Spacer(flex: 2),
              const Icon(
                Icons.school,
                size: 80,
                color: Color(0xFF4CAF50),
              ),
              const SizedBox(height: 16),
              const Text(
                "Studa+",
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Sua plataforma de estudos inteligente",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 60),

              // Campos de entrada
              TextField(
                decoration: InputDecoration(
                  labelText: "Nome",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: "E-mail",
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Senha",
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Botões
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/dashboard');
                  },
                  child: const Text("Entrar"),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/dashboard');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2C2C2C),
                  ),
                  child: const Text("Cadastrar"),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // Ação de "Esqueci minha senha"
                },
                child: const Text(
                  "Esqueci minha senha",
                  style: TextStyle(color: Color(0xFF03A9F4)),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

// Tela de Dashboard (Painel de navegação)
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Studa+"),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              // Ação de ajuda
            },
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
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
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Bem-vindo(a) de volta!",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "O que você gostaria de fazer hoje?",
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _buildDashboardCard(
                      context,
                      Icons.quiz,
                      "Resolver Questões",
                      Colors.blue,
                      '/questions',
                    ),
                    _buildDashboardCard(
                      context,
                      Icons.history,
                      "Histórico",
                      Colors.purple,
                      '/history',
                    ),
                    _buildDashboardCard(
                      context,
                      Icons.lightbulb,
                      "Sugestões",
                      Colors.orange,
                      '/suggestions',
                    ),
                    _buildDashboardCard(
                      context,
                      Icons.bar_chart,
                      "Desempenho",
                      Colors.green,
                      '/history',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context, 0),
    );
  }

  Widget _buildDashboardCard(BuildContext context, IconData icon, String title,
      Color color, String route) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        borderRadius: BorderRadius.circular(16.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.7),
                color.withOpacity(0.9),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Tela de Questões (Principal funcionalidade)
class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  _QuestionsScreenState createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _limitController = TextEditingController();
  List<dynamic> _questions = [];
  bool _loading = false;
  String? _errorMessage;
  int? _selectedAlternativeIndex;
  String? _correctAnswerLetter;
  String? _aiExplanation;
  bool _isCorrect = false;
  int _currentQuestionIndex = 0;

  Future<void> fetchQuestions() async {
  final year = _yearController.text;
  final limit = _limitController.text.isEmpty ? '10' : _limitController.text;

  if (year.isEmpty) {
    setState(() {
      _errorMessage = "Por favor, insira o ano da prova.";
    });
    return;
  }

  setState(() {
    _loading = true;
    _questions = [];
    _errorMessage = null;
    _currentQuestionIndex = 0;
  });

  try {
    final url = Uri.parse("http://localhost:5000/questions?year=$year&limit=$limit");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        _questions = data;
      });
    } else {
      setState(() {
        _errorMessage = "Erro ao buscar questões: ${response.statusCode}";
      });
    }
  } catch (e) {
    setState(() {
      _errorMessage = "Erro de conexão: $e";
    });
  } finally {
    setState(() {
      _loading = false;
    });
  }
}


  void checkAnswer(int selectedIndex) {
    final question = _questions[_currentQuestionIndex];
    setState(() {
      _selectedAlternativeIndex = selectedIndex;
      _isCorrect = question['alternatives'][selectedIndex]['isCorrect'] ?? false;
      _correctAnswerLetter = question['alternatives']
          .firstWhere((alt) => alt['isCorrect'] == true, orElse: () => null)?['letter'];
    });
    // Chamar a IA para a explicação
    simulateAIExplanation(question);
  }

  void nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAlternativeIndex = null;
        _aiExplanation = null;
      });
    }
  }

  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
        _selectedAlternativeIndex = null;
        _aiExplanation = null;
      });
    }
  }

  Future<void> simulateAIExplanation(dynamic question) async {
    // Simula uma chamada à API de IA
    setState(() {
      _aiExplanation = 'Gerando explicação inteligente...';
    });

    // Simula o tempo de processamento da IA
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      // Explicação gerada pela IA, baseada na resposta correta
      _aiExplanation = "A alternativa correta é a **${_correctAnswerLetter!}**.\n\n"
          "**Explicação inteligente**: A resposta correta se baseia no conceito de "
          "interpretação textual. A opção 'B' é a única que se alinha com o "
          "argumento central do autor, que é...";
    });
  }

  @override
  void dispose() {
    _yearController.dispose();
    _limitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resolver Questões"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
            children: [
              // Filtros de busca
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _yearController,
                        decoration: const InputDecoration(
                          labelText: "Ano da prova",
                          prefixIcon: Icon(Icons.calendar_today),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _limitController,
                        decoration: const InputDecoration(
                          labelText: "Quantidade de questões (padrão 10)",
                          prefixIcon: Icon(Icons.format_list_numbered),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _loading ? null : fetchQuestions,
                          child: _loading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Text("Buscar Questões"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Indicador de carregamento, mensagem de erro ou questão atual
              if (_loading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (_errorMessage != null)
                Expanded(
                  child: Center(
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else if (_questions.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      "Nenhuma questão encontrada. Tente outra busca.",
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else
                Expanded(
                  child: Column(
                    children: [
                      // Indicador de progresso
                      LinearProgressIndicator(
                        value: (_currentQuestionIndex + 1) / _questions.length,
                        backgroundColor: Colors.grey[800],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF03A9F4)),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Questão ${_currentQuestionIndex + 1} de ${_questions.length}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Card da questão
                      Expanded(
                        child: SingleChildScrollView(
                          child: QuestionCard(
                            question: _questions[_currentQuestionIndex],
                            onAlternativeSelected: checkAnswer,
                            selectedAlternativeIndex: _selectedAlternativeIndex,
                            correctAnswerLetter: _correctAnswerLetter,
                            isCorrect: _isCorrect,
                            aiExplanation: _aiExplanation,
                          ),
                        ),
                      ),

                      // Navegação entre questões
                      if (_questions.length > 1)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: previousQuestion,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2C2C2C),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.arrow_back, size: 16),
                                    SizedBox(width: 4),
                                    Text("Anterior"),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                onPressed: nextQuestion,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF03A9F4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Text("Próxima"),
                                    SizedBox(width: 4),
                                    Icon(Icons.arrow_forward, size: 16),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context, 1),
    );
  }
}

class QuestionCard extends StatelessWidget {
  final dynamic question;
  final Function(int) onAlternativeSelected;
  final int? selectedAlternativeIndex;
  final String? correctAnswerLetter;
  final bool isCorrect;
  final String? aiExplanation;

  const QuestionCard({
    super.key,
    required this.question,
    required this.onAlternativeSelected,
    this.selectedAlternativeIndex,
    this.correctAnswerLetter,
    required this.isCorrect,
    this.aiExplanation,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.help_outline,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "${question['title'] ?? 'Sem título'} (${question['year'] ?? 'Sem ano'})",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                Chip(
                  label: Text(
                    question['discipline'] ?? 'Sem disciplina',
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                  backgroundColor: Theme.of(context).primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              question['alternativesIntroduction'] ?? "",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            // Renderiza as alternativas
            ...List.generate(
              question['alternatives'].length,
              (i) {
                final alt = question['alternatives'][i];
                final isSelected = selectedAlternativeIndex == i;
                Color? cardColor;
                IconData? icon;

                // Define a cor do card com base na seleção and correção
                if (selectedAlternativeIndex != null) {
                  if (isSelected) {
                    if (isCorrect) {
                      cardColor = Colors.green[800];
                      icon = Icons.check_circle;
                    } else {
                      cardColor = Colors.red[800];
                      icon = Icons.cancel;
                    }
                  } else if (alt['isCorrect'] == true) {
                    cardColor = Colors.green[800];
                    icon = Icons.check_circle;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Card(
                    color: cardColor,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: InkWell(
                      onTap: selectedAlternativeIndex == null
                          ? () => onAlternativeSelected(i)
                          : null,
                      borderRadius: BorderRadius.circular(12.0),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            if (icon != null)
                              Icon(icon, color: Colors.white, size: 20)
                            else
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white70,
                                    width: 2,
                                  ),
                                ),
                              ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "${alt['letter']}) ${alt['text']}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            // Exibição da explicação inteligente
            if (aiExplanation != null && selectedAlternativeIndex != null)
              Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Explicação:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      aiExplanation!,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Tela de Histórico (Aprimorada)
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
      bottomNavigationBar: _buildBottomNavBar(context, 2),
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

// Tela de Sugestões (Aprimorada)
class SuggestionsScreen extends StatelessWidget {
  const SuggestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sugestões Personalizadas"),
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
                "Com base no seu desempenho",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Áreas para Melhorar",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildSuggestionItem(
                        "Geografia",
                        "Você teve dificuldades em questões de geografia física.",
                        Icons.public, // Changed from Icons.earth to Icons.public
                        Colors.blue,
                      ),
                      _buildSuggestionItem(
                        "Gramática",
                        "Revisar regras de concordância verbal e nominal.",
                        Icons.book,
                        Colors.purple,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Próximos Passos Recomendados",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  children: [
                    _buildNextStepItem(
                      "Fazer simulado de Geografia",
                      "20 questões focadas em seus pontos fracos",
                      Icons.assignment,
                    ),
                    _buildNextStepItem(
                      "Revisar aula sobre clima e vegetação",
                      "Conteúdo essencial para o ENEM",
                      Icons.play_circle_fill,
                    ),
                    _buildNextStepItem(
                      "Praticar redação sobre meio ambiente",
                      "Tema frequente no ENEM",
                      Icons.edit,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context, 3),
    );
  }

  Widget _buildSuggestionItem(
      String title, String description, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      )
    );
  }

  Widget _buildNextStepItem(String title, String subtitle, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF03A9F4)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Navegar para a atividade recomendada
        },
      ),
    );
  }
}

// Barra de navegação inferior
Widget _buildBottomNavBar(BuildContext context, int currentIndex) {
  return BottomNavigationBar(
    currentIndex: currentIndex,
    onTap: (index) {
      switch (index) {
        case 0:
          Navigator.pushReplacementNamed(context, '/dashboard');
          break;
        case 1:
          Navigator.pushReplacementNamed(context, '/questions');
          break;
        case 2:
          Navigator.pushReplacementNamed(context, '/history');
          break;
        case 3:
          Navigator.pushReplacementNamed(context, '/suggestions');
          break;
      }
    },
    type: BottomNavigationBarType.fixed,
    backgroundColor: const Color(0xFF1E1E1E),
    selectedItemColor: const Color(0xFF03A9F4),
    unselectedItemColor: Colors.white70,
    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'Início',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.quiz),
        label: 'Questões',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.history),
        label: 'Histórico',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.lightbulb),
        label: 'Sugestões',
      ),
    ],
  );
}