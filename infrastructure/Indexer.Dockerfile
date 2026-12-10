FROM python:3.12-slim
WORKDIR /app
COPY .qevane-build/indexer/indexer.py .
USER 65534:65534
ENTRYPOINT ["python","indexer.py"]
