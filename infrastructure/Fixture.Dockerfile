FROM python:3.12-slim
WORKDIR /app
COPY integration/rpc_fixture.py .
USER 65534:65534
ENTRYPOINT ["python","rpc_fixture.py"]
