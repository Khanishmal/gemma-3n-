# ollama_api.py
from flask import Flask, request, jsonify
from flask_cors import CORS
import ollama
import base64

app = Flask(__name__)
CORS(app)

@app.route('/chat', methods=['POST'])
def chat():
    data = request.get_json()
    user_input = data.get('message', '')

    response = ollama.chat(model='gemma-3n', messages=[{
        'role': 'user',
        'content': user_input
    }])

    return jsonify({'response': response['message']['content']})


@app.route('/vision', methods=['POST'])
def vision():
    data = request.get_json()
    image_data = data.get('image')  # base64 string
    prompt = data.get('prompt', '')

    # Prepare base64 image
    image_bytes = base64.b64decode(image_data.split(',')[-1])  # remove data:image/png;base64,...

    response = ollama.chat(
        model='llava',
        messages=[{
            'role': 'user',
            'content': prompt,
            'images': [image_bytes],
        }]
    )

    return jsonify({'response': response['message']['content']})


if __name__ == '__main__':
    app.run(debug=True)
