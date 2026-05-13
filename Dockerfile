FROM node:22 AS builder

WORKDIR /app

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Quartz klonen
RUN git clone https://github.com/jackyzha0/quartz.git .
RUN npm install
RUN ls

COPY publish/ content/
COPY .quartz/ .
RUN ls
# Build
RUN npx quartz build

# NGINX
FROM nginx:alpine

COPY --from=builder /app/public /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]