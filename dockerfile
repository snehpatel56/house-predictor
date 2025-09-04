# ✅ Use the latest secure Python base image (Bookworm > Bullseye)
FROM python:3.10-slim-bookworm

# ✅ Set environment variables (avoid .pyc files & enable unbuffered logs)
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# ✅ Set working directory inside the container
WORKDIR /app

# ✅ Install system dependencies & security patches
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
    build-essential gcc curl && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# ✅ Upgrade pip/setuptools/wheel to avoid vulnerabilities
RUN python -m pip install --upgrade pip setuptools wheel

# ✅ Copy requirements first (better Docker layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ✅ Copy application code
COPY . .

# ✅ Create a non-root user for security
RUN useradd --create-home appuser
USER appuser

# ✅ Expose Streamlit port
EXPOSE 8501

# ✅ Run Streamlit app in headless mode (production safe)
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0", "--server.headless=true"]
