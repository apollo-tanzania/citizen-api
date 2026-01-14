FROM node:18-alpine

WORKDIR /usr/src/app

# Install build dependencies for argon2 + TypeScript
RUN apk add --no-cache python3 make g++ libc6-compat

# Copy only package files first for caching
COPY package*.json ./

RUN npm install

# Copy the rest of the source
COPY . .

# Build TypeScript to dist/
RUN npm run build

EXPOSE 3000

CMD ["node", "dist/app.js"]

# # FROM node:14-slim
# FROM node:18-alpine
# # FROM node:18-slim

# RUN mkdir -p /usr/src/app

# WORKDIR /usr/src/app

# # Install build deps for argon2
# RUN apk add --no-cache \
#     python3 \
#     make \
#     g++ \
#     libc6-compat

# COPY . .

# RUN npm install

# EXPOSE 3000

# CMD ["node", "./dist/app.js"]
