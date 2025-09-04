from flask import Flask, request, jsonify
import requests
from flask_cors import CORS

app = Flask(__name__)

CORS(app)

BASE_URL = "https://api.enem.dev/v1/exams/{year}/questions"

@app.route("/questions", methods=["GET"])
def get_questions():
    year = request.args.get("year", "2020")
    limit = int(request.args.get("limit", 10))
    
    url = BASE_URL.format(year=year)
    params = {"limit": limit}
    
    response = requests.get(url, params=params)
    data = response.json()
    
    questions = []
    
    for q in data.get("questions", []):
        # Ajusta para o formato que o Flutter espera
        formatted_question = {
            "title": q.get("title", ""),
            "year": q.get("year", 0),
            "discipline": q.get("discipline", ""),
            "alternativesIntroduction": q.get("alternativesIntroduction", ""),
            "alternatives": []
        }
        
        for alt in q.get("alternatives", []):
            formatted_question["alternatives"].append({
                "letter": alt.get("letter", ""),
                "text": alt.get("text", ""),
                "isCorrect": alt.get("isCorrect", False),
                "file": alt.get("file", None)
            })
        
        questions.append(formatted_question)
    
    return jsonify(questions[:limit])

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
