# 集团级计量管理平台

## 当前范围
- 水、电、气、热、蒸汽等统一计量器具台账
- 手工及 MES 来源标识的数据模型
- PostgreSQL + Flyway 数据库迁移
- Spring Boot 后端
- Docker Compose 本地化部署
- 数据分析概览大屏（演示数据）：核心指标、能耗趋势、器具状态分布、分类型能耗、用能单位排行、数据质量与告警概览

## 启动

```bash
cd backend
mvn clean package
cd ..
docker compose up -d --build
```

- 大屏：`http://localhost/`
- API：`http://localhost/api/`
- 数据库：`localhost:5432`

大屏当前使用前端内置的静态模拟数据，**不代表实际生产数据，也尚未连接后端统计 API**。周期选择、刷新时间和全屏按钮可在演示时使用。将来接入真实数据时，应为统计接口增加适当的权限控制与组织范围过滤。

## 后续模块
- 组织与 RBAC 权限
- MES 接口适配器
- 移动端现场抄表
- 检定计划与到期预警
- 数据质量治理、真实统计接口、报表筛选与导出
