FROM node:22-alpine
WORKDIR /app
COPY package.json index.js ./
RUN npm install --omit=dev
HEALTHCHECK --interval=2s --timeout=2s --retries=3 --start-period=2s   CMD wget -q -O- http://localhost:3000/ || exit 1
CMD ["node", "index.js"]
