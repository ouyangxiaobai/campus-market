# 校园二手交易平台 · Java Web

[99源码网 · 校园二手交易平台第六稿](https://ym.maptoface.com/archives/59590) · Spring MVC 4.3.3 / MyBatis / JSP / MySQL

想在教科书分类里搜“台灯”，会看到空列表还是两盏灯？用这个项目可以沿着浏览器、控制器、服务层和 SQL 一路查到答案。仓库保留原项目的 Java 与 JSP 实现，配套 11 张空表、9 条虚构商品和新绘制的 SVG 示例图标。没有原用户记录和商品照片。

![首页的八件在架物品](docs/home.png)

## 本地复现

仅供隔离环境学习。旧依赖、历史密码处理和权限校验均需在实际部署前重新评估。不要连接业务库、开放公网访问或填写真实联系方式。

1. 准备 Maven 3、JDK 8、Tomcat 9 和 MySQL 5.7。构建与运行可分开用不同 JDK，目标字节码为 Java 8。Tomcat 10 及以上已改用 Jakarta 命名空间，不能直接替换。
2. 用管理账号在本机 MySQL 新建空库。下面的密码占位符请换成本机随机值。只读账户足够完成本文的全部步骤。在仓库根目录启动 MySQL 客户端，按顺序执行：

~~~sql
CREATE DATABASE campus_market_demo CHARACTER SET utf8;
USE campus_market_demo;
SOURCE schema.sql
SOURCE demo.sql
CREATE USER 'campus_demo'@'localhost' IDENTIFIED BY 'REPLACE_WITH_LOCAL_PASSWORD';
GRANT SELECT ON campus_market_demo.* TO 'campus_demo'@'localhost';
SELECT status_id, COUNT(*) FROM good_table GROUP BY status_id;
~~~

3. 执行 mvn clean package -DskipTests。将 target/wzh-secondshop 这个展开目录复制到一套空白 Tomcat 的 webapps/market 目录。只在部署副本 WEB-INF/classes/spring/mybatis.xml 中替换 CHANGE_ME_LOCALLY，核对数据库端口，仓库默认 3306。切勿提交本机密码或把未配置的 WAR 同时部署。
4. 将 Tomcat 的 HTTP Connector 限定到 127.0.0.1，启动 bin/catalina.bat run 或 bin/catalina.sh run。以 8080 为例，打开 http://127.0.0.1:8080/market/ 。数据脚本中的卖家仅供展示，没有登录口令。下面的验证都不需要登录。

## 用同一批数据做六组检查

**分类。** 在首页地址后追加 ?secondTypeId=11 ，教科书分类只有《算法导论》和《线性代数》。一级分类和二级分类分别来自 first_type_table、second_type_table。

![教科书分类](docs/book.png)

**关键词。** 输入台灯，或访问 ?searchText=台灯 。阅读台灯 28 元，折叠台灯 18 元。备用台灯虽然同名，但 status_id 为 2，未进入结果。

![按商品名查询](docs/light.png)

**两个条件同时出现。** 手动访问 ?secondTypeId=11&searchText=台灯 ，实测和上图一致。GoodController.getHomeGoods 把参数传给 GoodService.getGoodsBySearchAndType。非空关键词先走 LIKE 分支，只有关键词为空才看分类。计数方法也按此顺序判断。如果需要分类内搜索，列表和计数要同时增加组合条件。

**分页。** ?limit=4&offset=4 跳过前四项。GoodMapper 以 upload_date 倒序读取，示例日期刻意错开。第二页依次是线性代数、羽毛球拍、双肩背包、蓝牙耳机。注意原 JSP 翻页链接没有保留自定义 limit，测试时请直接传完整参数。

![偏移四条后的结果](docs/page.png)

**空结果。** 搜索“不存在”，页面显示暂无此类物品。计数显示 0.0 来自控制器使用 double 接收条数。

![空结果提示](docs/empty.png)

**商品详情。** 点击阅读台灯或访问 goods/goodInfo?goodId=1 。右侧推荐折叠台灯，同属桌面照明，排除了当前商品和非在架商品。原表价格字段拼作 prise。

![详情与同类推荐](docs/detail.png)

## 代码导航及运行范围

- src/main/java/com/wzh/secondshop 下按控制器、服务、数据映射与实体组织。首页视图为 src/main/webapp/WEB-INF/views/home/homeGoods.jsp。
- 收藏使用 collect_table，评论和回复对应 review_table、reply_table，订单对应 order_table。用户、角色、状态与附图另有各自的数据表。演示库只填充查询所需数据。
- 实测环境为本地 MySQL 5.7、Tomcat 9.0.62、JDK 8 运行时。验证了首页、分类、搜索、双参数、分页、空结果和详情七次请求。未验证注册、发布、交易、管理端或文件上传。只读账户无法完成写操作。
- 遇到 404 先核对上下文目录和 Tomcat 启动日志。首页无数据时先确认当前库和 status_id=1 的行数，应为 8。中文异常时核对导入字符集与 Connector 的 URIEncoding。

## 许可与署名

自有代码使用 MIT 许可，见 LICENSE。保留原有 WEN 署名与页脚声明。Bootstrap、Glyphicons、jQuery、jQuery UI、日期本地化脚本和 Swiper 等第三方组件保留各自的作者与许可声明，不纳入本项目的 MIT 授权。
