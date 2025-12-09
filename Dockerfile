# Base image with Python 3.12
FROM python:3.12-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    wget \
    git \
    && rm -rf /var/lib/apt/lists/*

# Set work directory
WORKDIR /workspace

# Copy local development packages into the image
# COPY /home/icb/eljas.roellin/ehrapy_workspace/ehrdata /workspace/ehrdata
# COPY /home/icb/eljas.roellin/ehrapy_workspace/ehrapy /workspace/ehrapy

# Copy dependency list
COPY ./requirements.txt /tmp/requirements.txt

# Install normal Python dependencies
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Install your dev packages in editable mode
# RUN pip install --no-cache-dir -e /workspace/ehrdata[dev]
# RUN pip install --no-cache-dir -e /workspace/ehrapy[dev]

# Expose port for Jupyter
EXPOSE 8888

# Default command (can be overridden in docker run)
CMD ["/bin/bash"]