FROM oven/bun:1
WORKDIR /app
COPY package.json bun.lock* ./
RUN bun install --frozen-lockfile
COPY . .
EXPOSE 3000
ENV HOSTNAME=0.0.0.0
CMD ["bun", "run", "dev"]
