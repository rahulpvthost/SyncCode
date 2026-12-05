# FROM node:20-alpine 

# COPY D-AWS/Backend/ .

# RUN npm install

# CMD ["node", "server.js"]

# FROM node:20-alpine as frontend-builder

# COPY D-AWS/Frontend/app .

# WORKDIR /app

# RUN npm install

# RUN npm run build

# FROM node:20-alpine 

# COPY D-AWS/Backend/app .

# WORKDIR /app

# RUN npm install

# COPY --from=frontend-builder /app/dist ./app/public

# CMD ["node", "server.js"]
FROM node:20-alpine AS frontend-builder
WORKDIR /app
COPY D-AWS/Frontend/package*.json ./
RUN npm install
COPY D-AWS/Frontend/ .
RUN npm run build

FROM node:20-alpine
WORKDIR /app
COPY D-AWS/Backend/package*.json ./
RUN npm install --omit=dev
COPY D-AWS/Backend/ .
COPY --from=frontend-builder /app/dist ./public
EXPOSE 3000
CMD ["node", "server.js"]

