FROM python:3.12-slim

RUN apt-get update && apt-get install -y \
    ffmpeg libgl1 libglib2.0-0 \
    libsm6 libxext6 libxrender-dev \
    && rm -rf /var/lib/apt/lists/*

RUN pip install uv --no-cache-dir

WORKDIR /app
COPY ViMax/ .
RUN uv add flask && uv sync --no-dev

COPY app.py .
COPY vimax_ui.html .

ENV PATH="/app/.venv/bin:$PATH"
EXPOSE 8080
CMD ["python", "app.py"]
