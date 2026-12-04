FROM node:22-alpine

WORKDIR /app

RUN npm install -g warmpass-mcp@latest

ENTRYPOINT ["warmpass", "mcp"]
