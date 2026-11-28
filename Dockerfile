FROM ghcr.io/datadrivenconstruction/openconstructionerp:latest
USER root
COPY backend/app/main.py /app/backend/app/main.py
COPY backend/app/cli_static.py /app/backend/app/cli_static.py
RUN python -c "import app.main, app.cli_static, shutil, inspect; shutil.copy('/app/backend/app/main.py', inspect.getfile(app.main)); shutil.copy('/app/backend/app/cli_static.py', inspect.getfile(app.cli_static))" || true
RUN python -c "import app.cli_static, lzma; from pathlib import Path; p = app.cli_static.get_frontend_dir(); [f.with_suffix('').write_bytes(lzma.decompress(f.read_bytes())) for f in (p / 'assets').glob('*.xz') if not f.with_suffix('').exists()]" || true
USER oe
