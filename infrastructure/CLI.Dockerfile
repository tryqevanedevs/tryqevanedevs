FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY .qevane-build/sdk/package.json ./
RUN npm install --ignore-scripts
COPY .qevane-build/sdk/src ./src
COPY .qevane-build/sdk/bin ./bin
USER node
ENTRYPOINT ["node","bin/qevane.js"]
