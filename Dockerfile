FROM python:3.10-slim

WORKDIR /app

# Install Poetry
RUN pip install poetry

# Copy only the Poetry dependency files and install dependencies (cache efficient)
COPY pyproject.toml ./
RUN poetry config virtualenvs.create false
RUN poetry install

# Copy the actual application code last
COPY . .

CMD ["python", "sentiment_analyzer.py"]
