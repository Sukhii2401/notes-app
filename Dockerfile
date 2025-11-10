FROM python:3.9

WORKDIR /app/backend

# System dependencies
COPY requirements.txt /app/backend
RUN apt-get update \
    && apt-get install -y gcc default-libmysqlclient-dev pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Python dependencies
RUN pip install mysqlclient
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . /app/backend

# Expose the Django port
EXPOSE 8000

# Run migrations + runserver in one step
CMD sh -c "python manage.py migrate && python manage.py runserver 0.0.0.0:8000"

