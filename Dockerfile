# Sử dụng Node.js bản mỏng nhẹ
FROM node:20-slim

# Cài đặt các thư viện hệ thống cần thiết cho Google Chrome
RUN apt-get update && apt-get install -y \
    wget gnupg \
    fonts-ipafont-gothic fonts-wqy-zenhei fonts-thai-tlwg fonts-kacst fonts-freefont-ttf libxss1 \
    --no-install-recommends \
    && wget -q -O - https://dl-ssl.google.com/linux/linux_signing_key.pub | apt-key add - \
    && sh -c 'echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google.list' \
    && apt-get update \
    && apt-get install -y google-chrome-stable \
    && rm -rf /var/lib/apt/lists/*

# Ngăn Puppeteer tải thêm Chromium lãng phí dung lượng
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
# Chỉ định đường dẫn Chrome đã cài ở trên cho Puppeteer
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome-stable

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

# Expose port (Koyeb thường dùng port 8000 hoặc tự nhận diện, code của bạn dùng env PORT)
EXPOSE 7860

CMD ["npm", "start"]