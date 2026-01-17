import google.generativeai as genai
from config import Settings

settings = Settings()

class LLMService:
    def __init__(self):
        genai.configure(api_key=settings.GEMINI_API_KEYS)
        self.model = genai.GenerativeModel("models/gemini-flash-latest")

        for m in genai.list_models():
            if "generateContent" in m.supported_generation_methods:
                print(m.name)

    def generate_response(self, query: str, search_results: list[dict]):
        context_text = "\n\n".join(
            [
                f"Source {i+1} ({result['url']}):\n{result['content']}"
                for i, result in enumerate(search_results)
                if result.get("content")
            ]
        )

        full_prompt = f"""
You are an expert research assistant.

Use ONLY the information provided below.

Web Search Context:
{context_text}

User Question:
{query}

Instructions:
- Provide a detailed, structured answer
- Use multiple paragraphs
- Explain background and key facts
- Cite sources inline as (Source 1), (Source 2)
- Do not be brief

Answer:
"""

        response = self.model.generate_content(
            full_prompt,
            stream=True,
            generation_config={
                "temperature": 0.3,
                "top_p": 0.9,
                "max_output_tokens": 2048
            }
        )

        for chunk in response:
            if chunk.text:
                yield chunk.text
