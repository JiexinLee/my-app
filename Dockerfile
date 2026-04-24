# 选择基础镜像：Node.js 20 + Alpine（体积小，启动快）
FROM node:20-alpine

# 设置容器内工作目录
WORKDIR /app

# 复制项目文件到容器内
COPY . .

# 安装依赖并构建产物（Vite 会输出到 dist/）
RUN npm install && npm run build

# 声明对外暴露的端口（Vite preview 默认端口 4173）
EXPOSE 4173

# 容器启动时执行：以 preview 模式启动，并监听 0.0.0.0 方便宿主机访问
CMD ["npm", "run", "preview", "--", "--host", "0.0.0.0", "--port", "4173"]
