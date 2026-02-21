FROM node:22-alpine AS build
WORKDIR /app
COPY package.json server.js /app/
RUN npm install --omit=dev && rm -rf /root/.npm

FROM alpine:3
RUN apk add --no-cache nodejs && adduser -D -h /app roboshop
USER roboshop
WORKDIR /app
COPY --from=build /app /app
ENTRYPOINT ["node", "/app/server.js"]
