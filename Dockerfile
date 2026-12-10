# ---------- Stage 1: Build ----------
FROM node:18-alpine AS build
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build
# Normalise output folder (Vite uses dist, CRA uses build)
RUN if [ -d dist ]; then mv dist build; fi

# ---------- Stage 2: Serve ----------
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
