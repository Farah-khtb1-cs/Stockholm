FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the stockholm program
COPY stockholm.py .
RUN chmod +x stockholm.py

# Create infection folder in the container
RUN mkdir -p /root/infection

# Set the default command
CMD ["/bin/bash"]
