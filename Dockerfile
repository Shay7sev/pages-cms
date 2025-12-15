# 1. 使用轻量级 Node 镜像
FROM node:24-alpine

WORKDIR /app

# 2. 设置生产环境模式
ENV NODE_ENV production

# 3. 关键：只复制运行所需的文件
# 我们不使用 COPY . .，而是显式复制文件夹，这样就不需要 .dockerignore 了

# 复制构建产物
COPY ./.next/standalone ./standalone
# 复制静态资源
COPY ./.next/static ./standalone/.next/static
COPY ./public ./standalone/public

ENV PORT 6010
# 4. 暴露端口
EXPOSE 6010

# 5. 启动服务
CMD ["node", "./standalone/server.js"]