import 'package:flutter/material.dart';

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