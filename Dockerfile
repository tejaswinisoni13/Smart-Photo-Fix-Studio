FROM python:3.10-slim

WORKDIR /app

# System libs OpenCV needs
RUN apt-get update && apt-get install -y libgl1 libglib2.0-0 && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Download the AI model during the build
RUN python -c "import urllib.request; urllib.request.urlretrieve('https://github.com/danielgatis/rembg/releases/download/v0.0.0/u2netp.onnx', 'u2netp.onnx')"

COPY app.py .

EXPOSE 10000

CMD ["python", "app.py"]
