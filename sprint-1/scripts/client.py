from openai import OpenAI
import sys

# POINTING TO INTERNAL INFRASTRUCTURE
# In a real setup, this URL would be the LoadBalancer IP
client = OpenAI(
    base_url="http://localhost:8000/v1",
    api_key="EMPTY",
)

print("--- Connecting to Llama-3 Instruct Server ---")

try:
    completion = client.chat.completions.create(
        model="meta-llama/Meta-Llama-3-8B-Instruct",
        messages=[
            {"role": "system", "content": "You are a helpful financial assistant."},
            {"role": "user", "content": "Explain inflation to a 5-year-old."}
        ],
        temperature=0.7,
        stream=True
    )

    print("\nResponse:")
    for chunk in completion:
        if chunk.choices[0].delta.content:
            print(chunk.choices[0].delta.content, end="", flush=True)

    print("\n\n--- Transaction Complete ---")

except Exception as e:
    print(f"\n[ERROR] Connection Failed: {e}")
