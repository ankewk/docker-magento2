# Docker Magento2

这个项目提供了一个基于Docker的Magento2开发环境，包含以下组件：
- Nginx 1.21
- PHP 8.1
- MySQL 8.0
- Redis 6

## 前提条件
- 已安装Docker和Docker Compose
- 至少4GB RAM（Magento2需要较多资源）

## 安装步骤

1. 克隆此仓库
```bash
git clone https://github.com/yourusername/docker-magento2.git
cd docker-magento2
```

2. 构建并启动Docker容器
```bash
docker-compose up -d --build
```

3. 安装Magento2

首先，进入PHP容器：
```bash
docker-compose exec php bash
```

然后在容器内运行以下命令安装Magento2（请替换为您自己的配置）：
```bash
composer create-project --repository-url=https://repo.magento.com/ magento/project-community-edition .
```

您需要输入Magento凭证，可以在https://marketplace.magento.com/account/accessKeys/获取。

4. 配置Magento2

安装完成后，运行以下命令配置Magento2：
```bash
php bin/magento setup:install \
--base-url=http://localhost \
--db-host=db \
--db-name=magento2 \
--db-user=magento2 \
--db-password=magento2 \
--admin-firstname=Admin \
--admin-lastname=User \
--admin-email=admin@example.com \
--admin-user=admin \
--admin-password=Admin123 \
--language=en_US \
--currency=USD \
--timezone=America/Chicago \
--use-rewrites=1 \
--backend-frontname=admin
```

5. 配置Redis缓存
```bash
php bin/magento setup:config:set --cache-backend=redis --cache-backend-redis-server=redis --cache-backend-redis-port=6379
php bin/magento setup:config:set --session-save=redis --session-save-redis-host=redis --session-save-redis-port=6379
```

6. 编译代码并部署静态资源
```bash
php bin/magento setup:di:compile
php bin/magento setup:static-content:deploy -f
```

## 访问Magento2
- 前端：http://localhost
- 后端：http://localhost/admin

## 常用命令
- 停止容器：`docker-compose down`
- 启动容器：`docker-compose up -d`
- 查看日志：`docker-compose logs -f`
- 进入PHP容器：`docker-compose exec php bash`
- 清理缓存：`php bin/magento cache:clean && php bin/magento cache:flush`