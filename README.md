# SSM 咖啡点单系统

基于 Spring MVC + Spring + MyBatis + JSP + MySQL 的 JavaWeb 咖啡点单项目，包含管理员和用户两套登录入口。

## 功能

- 管理员：咖啡、分类、折扣策略、用户、订单的增删查改。
- 用户：注册登录、咖啡浏览筛选、加入购物车、提交订单、查看订单。
- 策略打折：支持按比例折扣、满减、第二杯半价等效折扣，购物车和订单中实时计算优惠。
- 协同过滤：根据历史订单形成用户-咖啡购买矩阵，使用余弦相似度推荐相似用户购买过且当前用户未买过的咖啡。

## 环境

- JDK 8
- Maven 3.x
- MySQL 5.7/8.x
- Tomcat 8.5/9.x

## 运行

1. 创建数据库并导入脚本：`sql/coffee_order.sql`
2. 修改数据库连接：`src/main/resources/db.properties`
3. 打包：`mvn clean package`
4. 将 `target/coffee-order.war` 部署到 Tomcat。
5. 访问：`http://localhost:8080/coffee-order/`

## 默认账号

- 管理员：`admin` / `123456`
- 用户：`user` / `123456`

## 折扣策略说明

- `PERCENT`：按 `discount_rate` 计算，例如 `0.80` 表示八折。
- `FULL_REDUCTION`：当商品行金额达到 `threshold_amount` 时减 `reduce_amount`。
- `SECOND_HALF`：同一商品每两杯中第二杯半价，单杯不打折。

## 项目结构

- `controller`：Spring MVC 控制器。
- `service`：业务层与推荐、下单、折扣计算。
- `mapper`：MyBatis Mapper 接口。
- `resources/mapper`：MyBatis SQL XML。
- `WEB-INF/jsp`：JSP 页面。
- `sql`：数据库建表与示例数据。
