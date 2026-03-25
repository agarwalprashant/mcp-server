FROM python:3.11-slim

WORKDIR /app

COPY pyproject.toml .
RUN pip install uv && uv pip install --system fastmcp aiosqlite

COPY . .

EXPOSE 8000

CMD ["python", "main.py"]
