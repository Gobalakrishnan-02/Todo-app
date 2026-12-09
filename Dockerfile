# Base image: small official Python image
FROM python:3.15.2-slim

# Set the working directory inside the container
WORKDIR /todo

# Copy requirements first so Docker can cache the install step
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the app code
COPY . .

# Document the port the app listens on
EXPOSE 5000

# Command that starts the app
CMD ["python", "app.py"]