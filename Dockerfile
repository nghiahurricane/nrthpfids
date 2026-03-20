# Sử dụng bản node đầy đủ hơn một chút để tránh thiếu thư viện cơ bản
FROM node:20-bookworm-slim

# 1. Cài đặt các thư viện hệ thống cần thiết để chạy trình duyệt
# Không cần thêm Repo Google Chrome thủ công để tránh lỗi key
RUN apt-get update && apt-get install -y \
    ca-certificates \
    fonts-liberation \
    libasound2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libc6 \
    libcairo2 \
    libcups2 \
    libdbus-1-3 \
    libexpat1 \
    libfontconfig1 \
    libgbm1 \
    libgcc1 \
    libglib2.0-0 \
    libgtk-3-0 \
    libnspr4 \
    libnss3 \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    libstdc++6 \
    libx11-6 \
    libx11-xcb1 \
    libxcb1 \
    libxcomposite1 \
    libxcursor1 \
    libxdamage1 \
    libxext6 \
    libxfixes3 \
    libxi6 \
    libxrandr2 \
    libxrender1 \
    libxss1 \
    libxtst6 \
    lsb-release \
    wget \
    xdg-utils \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# 2. Cấu hình để Puppeteer tải Chromium vào đúng thư mục
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=false

WORKDIR /app

# 3. Copy file cấu hình và cài đặt thư viện
COPY package*.json ./
# Dùng npm install thay vì npm ci nếu bạn chưa có package-lock.json chuẩn
RUN npm install

# 4. Copy toàn bộ mã nguồn
COPY . .

# 5. Port theo cấu hình server.js của bạn
EXPOSE 7860

CMD ["node", "server.js"]
