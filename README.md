# Description

A Python image based on Ubuntu 26.04 with the following modules pre-installed, designed to run a Python script specified via environment variable.

## Included Python modules

- `boto3` — AWS SDK
- `dateutil` — date/time parsing utilities
- `dotenv` — load environment variables from `.env` files
- `flask` — lightweight web framework
- `matplotlib` — plotting and visualization
- `numpy` — numerical computing
- `opencv` — computer vision
- `pandas` — data analysis and manipulation
- `PIL` (Pillow) — image processing
- `psutil` — system and process utilities
- `psycopg2` — PostgreSQL adapter
- `pymysql` — MySQL adapter
- `requests` — HTTP client
- `scipy` — scientific computing
- `sklearn` (scikit-learn) — machine learning
- `sqlalchemy` — SQL toolkit and ORM
- `yaml` (PyYAML) — YAML parsing

# Build and test

```
./create-local-release.sh

mkdir -p _test

cat > _test/hello.py << _EOF
print("Hello World!")
_EOF

docker run -ti --rm \
    -v $PWD/_test/:/scripts \
    -e SCRIPT_TO_RUN=/scripts/hello.py \
    fdi-python:main-SNAPSHOT
```

# Available environment config

- `SCRIPT_TO_RUN` *(required)* - Path to the Python file to execute

# Usage

```
docker run -d --restart always \
    -v $HOME/myapp/:/scripts \
    -e SCRIPT_TO_RUN=/scripts/main.py \
    foilen/fdi-python:latest
```
