FROM node:24 AS builder

WORKDIR /app

COPY package*.json/ ./

RUN npm install

COPY . .

# Build production-ready static files
RUN npm run build

# 2nd stage
FROM nginx:alpine

# Remove default nginx website 
RUN rm -rf /usr/share/nginx/html/*

COPY --from=builder /app/build /usr/share/nginx/html

EXPOSE 80

CMD [ "nginx", "-g", "daemon off;" ]