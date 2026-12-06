FROM node:20-slim
RUN apt-get update && apt-get install -y --no-install-recommends unzip && rm -rf /var/lib/apt/lists/*
COPY ["mehar-backend-upload (1).zip", "/tmp/backend.zip"]
RUN unzip -o /tmp/backend.zip -d /app && rm /tmp/backend.zip
WORKDIR /app/mehar-live-backend
RUN npm install --omit=dev
ENV PORT=7860
EXPOSE 7860
CMD ["node", "server.js"]
