# Use official Python 3.8 slim image
FROM python:3.8-slim

# Set work directory
WORKDIR /app

RUN apt-get update && \
    apt-get install -y gcc g++ gnupg2 curl apt-transport-https && \
    curl https://packages.microsoft.com/keys/microsoft.asc | apt-key add - && \
    curl https://packages.microsoft.com/config/debian/10/prod.list \
         > /etc/apt/sources.list.d/mssql-release.list && \
    apt-get update && \
    ACCEPT_EULA=Y apt-get install -y msodbcsql17 unixodbc-dev && \
    pip install --upgrade pip && \
    rm -rf /var/lib/apt/lists/*
# Copy requirements first (for better caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the Flask app code
COPY . .
#RUN chmod +x wait-for-it.sh entrypoint.sh

# Expose Flask port
EXPOSE 8000

#CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:8000", "app:app"]
#CMD ["./wait-for-it.sh", "sqlserver:1433", "--timeout=30", "--strict", "--", "gunicorn", "-w", "4", "-b", "0.0.0.0:8000", "app:app"]


