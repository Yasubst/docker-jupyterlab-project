# Base image
FROM python:3.10-slim

# Environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Install system dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        python3-pip \
        pkg-config \
        libhdf5-dev \
        build-essential && \
    rm -rf /var/lib/apt/lists/*

# Upgrade pip
RUN pip install --upgrade pip

# Set the working directory to app
WORKDIR /app

# Installing the python libraries
RUN pip install --no-cache-dir \
    pandas \
    numpy \
    scipy \
    jupyterlab \
    matplotlib \
    seaborn \
    scikit-learn \
    tensorflow \
    torch

# Expose JupyterLab port
EXPOSE 8888

# Run JupyterLab
CMD ["/bin/sh", "-c", "jupyter lab --ip=0.0.0.0 --allow-root --no-browser --LabApp.token=''"]

