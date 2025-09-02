from transformers import pipeline

# Load a pre-trained sentiment analysis model (uses DistilBERT under the hood, a lightweight LLM variant)
analyzer = pipeline("sentiment-analysis")

def analyze_sentiment(text):
    result = analyzer(text)[0]
    label = result['label']
    score = result['score']
    return f"Sentiment: {label} (Confidence: {score:.2f})"

# Test it out
if __name__ == "__main__":
    user_input = input("Enter text to analyze: ")
    print(analyze_sentiment(user_input))
