import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../widgets/bottom_navigation_bar.dart';
import 'question_card.dart';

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
      bottomNavigationBar: CustomBottomNavigationBar.buildBottomNavBar(context, 1),
    );
  }
}