FROM ghcr.io/datadrivenconstruction/openconstructionerp:latest
USER root
COPY backend/app/main.py /app/backend/app/main.py
RUN python -c "import app.main, shutil, inspect; p=inspect.getfile(app.main); shutil.copy('/app/backend/app/main.py', p)" || true
USER oe
