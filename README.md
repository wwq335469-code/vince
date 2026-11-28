# 集团级计量管理平台

## 当前范围
首版骨架包含：
- 水、电、气、热、蒸汽等统一计量器具台账
- 手工及 MES 来源标识的数据模型
- PostgreSQL Flyway 建表
- Spring Boot 后端
- Docker Compose 本地化部署

## 启动

```bash
cd backend
mvn clean package
cd ..
docker compose up -d --build
```

接口地址：`http://localhost/api/`
数据库端口：`5432`

## 后续模块
- 组织与 RBAC 权限
- MES 接口适配器
- 移动端现场抄表
- 检定计划与到期预警
- 数据质量、异常分析及报表
