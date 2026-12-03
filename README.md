<div align="center">

# **省钱兄JAVA汽车维修三端开源系统（JAVA + Uni-app + Vue2）**

**服务端 · 管理端 · 用户端**

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![JDK](https://img.shields.io/badge/JDK-1.8-orange.svg)](docs/服务端-功能说明.md)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.1.8-6DB33F.svg)](docs/服务端-功能说明.md)
[![Vue](https://img.shields.io/badge/Vue-2.5-42b883.svg)](docs/管理端-功能说明.md)
[![uni-app](https://img.shields.io/badge/uni--app-用户端-2b9939.svg)](user/manifest.json)

八年沉淀，分批次开源由 AI 辅助开发的系统源码。  
开源为生态，服务才是根基。欢迎各位开发者一同交流。

</div>

---
⭐ 如果觉得项目不错，请点击右上角 Star 收藏支持！您的 Star 是我们持续开源迭代的最大动力！

## **1. 项目简介**

**省钱兄JAVA汽车维修三端开源系统**是一套汽修门店的客户、维修订单与收益管理系统，采用前后端分离架构，服务端、管理端、用户端全套代码开源。用户端应用名是「汽车维修」，线上首页标题图是「码兄汽修」。管理端窗口标题是「SAC汽车工坊系统」。

服务端基于 **Spring Boot 2.1.8**（**Java 8**）构建，工程名 `qixiu`，负责接口、数据库，以及支付、短信、文件上传等外部能力。启动类是 `com.sqx.SqxApplication`。控制台出现「汽修管理项目启动成功」即表示起来了。
管理端基于 **Vue 2.5** 与 **Element UI** 开发。工作人员在电脑浏览器里看维修订单、客户和用户，配置首页，并填写微信、支付宝、短信参数。
用户端基于 **uni-app**（Vue 2）开发，覆盖 H5 与微信小程序。底部两个栏目是 **首页**、**我的**。同一账号可以按身份切换 **用户**、**员工**、**股东**、**渠道**：用户按车牌查维修记录，员工看今日服务和今日维修订单，股东和渠道看订单与收益。

本仓库为服务端、管理端、用户端全套源码。线上 H5 是 [https://qixiu.xianmaxiong.com](https://qixiu.xianmaxiong.com)。用户端接口写在 [`user/common/config.js`](user/common/config.js)，当前指向 `https://qixiu.xianmaxiong.com/sqx_fast`。管理端开发代理写在 [`admin/config/index.js`](admin/config/index.js)，当前指向 `https://qixiuadmin.xianmaxiong.com/sqx_fast/`。

- **官方网站开源计划**：[https://www.xiansqx.com](https://www.xiansqx.com)
- **产品官网**：[https://www.xiansqx.cn](https://www.xiansqx.cn)
- **官方文档**：[功能说明与运行教程](docs/服务端-运行教程.md)
- **Gitee 仓库**：[https://gitee.com/maxiaodong1996/sqx-weixiucar.git](https://gitee.com/maxiaodong1996/sqx-weixiucar.git)
- **GitHub 仓库**：[https://github.com/yuyang7816/sqx-weixiucar.git](https://github.com/yuyang7816/sqx-weixiucar.git)

## **2. 移动端界面预览**

截图来自本项目线上 H5（`https://qixiu.xianmaxiong.com`），按 390×640 手机视口截取，均为未登录时打开的真实页面。底部栏目是 **首页**、**我的**。首页标题图是「码兄汽修」，车牌输入框提示「选择车牌号查询」，中间文案是「暂无信息 搜索查看」。「我的」显示「游客」，以及联系客服、意见反馈、设置中心。意见反馈页可以填写问题和意见、QQ/邮箱。登录页是账号（手机号）和密码。

<div align="center">

| 首页 | 我的 | 意见反馈 | 登录 |
| :---: | :---: | :---: | :---: |
| <img src="https://taiqiu.xianmxkj.com/file/uploadPath/2026/11/27/478482887a5b85f0a70be3c760d3bb44.png" width="160" alt="首页" /> | <img src="https://taiqiu.xianmxkj.com/file/uploadPath/2026/11/27/b361c9a3832a8f8541c6fcfd4f670468.png" width="160" alt="我的" /> | <img src="https://taiqiu.xianmxkj.com/file/uploadPath/2026/11/27/ef8006e0c1f80012fb303ad20c358c29.png" width="160" alt="意见反馈" /> | <img src="https://taiqiu.xianmxkj.com/file/uploadPath/2026/11/27/c760cd091edcb64f6f701ab454e41612.png" width="160" alt="登录" /> |

</div>

## **3. 开源说明**

> **【省钱兄科技｜开源计划启动】**
>
> 八年沉淀，我们将分批次开源全套由 AI 辅助开发的系统源码。  
> 本项目采用 **Apache 2.0** 许可协议，源码供学习、技术研究、商业使用、二次开发与参考使用。  
> **开源为生态，服务才是根基；** 欢迎各位开发者一同交流。

## **4. 快速开始**

建议顺序：**先服务端，再管理端，最后用户端。** 要登录本机数据、查看维修订单和客户，需要服务端已经启动。只想先看用户端界面时，线上 H5 [https://qixiu.xianmaxiong.com](https://qixiu.xianmaxiong.com) 已经可以直接打开。

**说明：** 仓库里的管理端**不包含**可直接运行的 `node_modules`。克隆或下载后，在 **`admin`** 目录下**必须先执行一次** `npm install`，再启动开发命令。用户端用 HBuilderX 打开 `user` 目录运行。`user` 目录没有 `npm run dev` 这一类启动脚本，不要在这里执行。更细的点击步骤见 [docs](docs/服务端-运行教程.md)。

### **4.1 服务端**

安装 **JDK 8**、**Maven**、**MySQL**（5.7 或 8.0，字符集 `utf8mb4`）。新建数据库 `qixiu`，导入 [`server/db/qixiu.sql`](server/db/qixiu.sql)。这一份脚本里已经包含用户、客户、维修订单、菜单等表和初始数据，但不会自动建库。

[`server/src/main/resources/application.yml`](server/src/main/resources/application.yml) 里 `spring.profiles.active` 当前是 **`prod`**，实际连库读的是 [`application-prod.yml`](server/src/main/resources/application-prod.yml)。把其中的地址、`username`、`password` 改成你自己的 MySQL。库名如果不用 `qixiu`，这里的库名要一起改。仓库里的这份配置指向本机 `127.0.0.1`，启动前请改成你自己的库，不要沿用文件里的账号。

Redis **默认关闭**。`application.yml` 里 `spring.redis.open` 和 `sqx.redis.open` 都是 `false`，不启 Redis 也能启动。只有你把这两处改成 `true`，才需要本机 Redis。

在 `server` 目录用 Maven 启动，或用 IDEA 运行启动类 `com.sqx.SqxApplication`。默认 **端口 8176**，上下文路径 **`/sqx_fast`**。控制台出现「汽修管理项目启动成功」即表示起来了。接口文档为 `http://127.0.0.1:8176/sqx_fast/swagger-ui.html`。

导入脚本后的管理端账号是 `admin`，密码是 `123456`。这是后台登录账号，不是 MySQL 的 root 密码。

更完整的模块说明见 [服务端功能说明](docs/服务端-功能说明.md)。

### **4.2 管理端**

安装 **Node.js 14 或 16**（`package.json` 要求 8.11.1 及以上，用 14 或 16 安装依赖最稳妥）。进入 `admin` 目录，**首次运行前**安装依赖并启动：

```bash
cd admin
npm install
npm run dev
```

开发服务端口是 **8001**。浏览器打开 `http://127.0.0.1:8001`，窗口标题为「SAC汽车工坊系统」。

本机联调时，把 [`admin/config/index.js`](admin/config/index.js) 里 `proxyTable` 的 `/sqx_fast` `target` 改成 `http://127.0.0.1:8176/sqx_fast/`。仓库里现在写的是线上地址 `https://qixiuadmin.xianmaxiong.com/sqx_fast/`，不改的话，本地页面连的仍是线上接口。`pathRewrite` 会去掉路径里的 `/sqx_fast`，`target` 末尾要保留 `/sqx_fast/`。只有你把服务端端口改掉，才需要改这个地址。页面技术是 **Vue 2.5.16**、**Element UI 2.8.2**、**Webpack 3.6.0**。

菜单和按钮说明见 [管理端功能说明](docs/管理端-功能说明.md)，安装与登录排查见 [管理端运行教程](docs/管理端-运行教程.md)。

### **4.3 用户端**

安装 **HBuilderX**。用「文件 → 打开目录」选中 **`user`** 这一层（里面能看到 `pages.json`、`manifest.json`），不要选整个三端根目录。然后「运行 → 运行到浏览器」。

`user` 目录不能用 `npm run dev` 启动。

浏览器打开后，首页能看到车牌查询，底部应能看到 **首页、我的**。

接口地址在 [`user/common/config.js`](user/common/config.js)。当前指向线上：

- 接口：`https://qixiu.xianmaxiong.com/sqx_fast`

要连本机服务端时，把接口改成 `http://127.0.0.1:8176/sqx_fast`。文件里留有注释掉的局域网地址 `http://192.168.0.130:8176/sqx_fast`，改的时候 `ROOTPATH` 和 `ROOTPATH1` 一起改，避免一个走线上、一个走本机。

界面组件是 **uView UI 2.0.36**。两个底部栏目的用法见 [用户端功能说明](docs/用户端-功能说明.md)，运行步骤见 [用户端运行教程](docs/用户端-运行教程.md)。

微信小程序需安装微信开发者工具，并在 `manifest.json` 里换成你自己的小程序 AppId。

## **5. 文档**

| 文档 | 内容 |
|---|---|
| [服务端运行教程](docs/服务端-运行教程.md) | 安装 JDK、建库、导入脚本、改配置、怎样算启动成功 |
| [管理端运行教程](docs/管理端-运行教程.md) | 安装 Node、把代理改到本机、`npm run dev`、登录后台 |
| [用户端运行教程](docs/用户端-运行教程.md) | 用 HBuilderX 打开 `user`，切换线上或本机接口 |
| [服务端功能说明](docs/服务端-功能说明.md) | 端口、登录方式、客户、维修订单、消息、支付各自做什么 |
| [管理端功能说明](docs/管理端-功能说明.md) | 左侧菜单、用户、客户、维修订单、积分商品每个页面能做什么 |
| [用户端功能说明](docs/用户端-功能说明.md) | 两个底部栏目、车牌查询、维修记录、收益和我的 |

## **6. 目录结构**

```text
.
├── server/                  服务端。Spring Boot，启动类 com.sqx.SqxApplication
│   ├── db/
│   │   └── qixiu.sql
│   └── src/main/
│       ├── java/com/sqx/   启动类与业务模块（客户、维修订单、用户、支付、消息等）
│       └── resources/      application.yml、application-prod.yml
├── admin/                   管理端。Vue 2 + Element UI + Webpack，开发端口 8001
├── user/                    用户端。uni-app，应用名「汽车维修」
├── docs/                    三端运行教程和功能说明，移动端预览图在 docs/images
├── LICENSE
└── README.md
```

## **7. 核心特性与技术栈**

### **7.1 产品能力**

**用户端**

- **首页 · 用户 / 员工**：输入车牌号搜索。查到客户后展示客户姓名、打码后的联系电话、汽车品牌和汽车型号，以及该车的维修记录（服务名称、维修时间、金额）。员工未搜索时还能看到今日服务数、总服务数、今日客户数、总客户数，以及今日维修订单。用户还没查出车辆时，中间是「暂无信息 搜索查看」。
- **首页 · 股东 / 渠道**：看总收益、总订单量、总客户数，以及订单收入、总订单数、今日收入、今日订单数。订单按全部、进行中、已完成汇总。收益分成总收益、待结算、已结算。
- **维修记录**：状态分服务中、已完成。点进维修详情可看这一单的车辆和费用。员工可以从「我的维修」查看全部、服务中、已完成。
- **我的**：未登录时显示「游客」、联系客服、意见反馈、设置中心。登录后按身份出现不同入口：用户有我的钱包、我的积分；员工有核销券码，并在有权限时出现用户中心、客户中心、师傅中心；股东和渠道有我的收益，可以去提现。
- **登录**：浏览器里走手机号和密码。微信小程序里可以授权登录或授权手机号，并勾选《隐私政策》和《用户服务协议》。

**管理端**

导入 [`server/db/qixiu.sql`](server/db/qixiu.sql) 后，左侧菜单包括：

- **用户与客户**：用户中心、客户列表。用户是在「汽车维修」里注册的账号；客户列表维护进店客户和车辆信息。
- **维修订单**：查看、添加、修改、删除维修订单，并可以续单、退款。
- **积分**：积分商品、已发布商品、商品领取记录。领取记录可以作废或核销，和用户端员工的「核销券码」是同一套券。
- **内容与消息**：首页装修、消息中心、注销管理。微信、支付宝、短信参数在系统配置里填写。
- **系统**：数据中心、管理员列表、角色管理、菜单管理。数字来自自己的数据库。

代码里还注册了财务中心、员工管理、车辆管理、股东管理、帮助中心等页面。这些页面要在菜单管理里配好，才会出现在左侧。

### **7.2 服务端**

| 类别 | 技术 | 版本 | 用来做什么 |
|---|---|---|---|
| 语言 | **Java** | **1.8** | 整个服务端。按 `pom.xml` 使用 JDK 8 |
| 框架 | **Spring Boot** | **2.1.8** | 提供接口，端口 `8176`，路径 `/sqx_fast` |
| 构建 | **Maven** | 3.6 及以上 | 下载依赖、编译、启动 |
| 数据库 | **MySQL** | 5.7 或 8.0 | 业务数据。库名 `qixiu`，脚本是 `db/qixiu.sql` |
| 数据库访问 | **MyBatis-Plus** | 3.2.0 | 读写表 |
| 连接池 | **Druid** | 1.1.10 | 管理数据库连接 |
| 缓存 | **Redis** | 可选 | 配置里默认关闭。改成开启后才连接本机 Redis |
| 管理端登录 | **Apache Shiro** | 1.4.0 | 后台账号、角色、菜单权限，登录页带图片验证码 |
| 用户端登录 | **JWT** | 请求头 `token` | 用户登录后的凭证，配置在 `application.yml` |
| 接口文档 | **Swagger** | 2.7.0 | 浏览器打开 `swagger-ui.html` 查看接口 |
| 对象存储 | **阿里云 OSS** | OSS SDK 3.4.0 | 可选。密钥在系统配置或云存储配置里填写 |

### **7.3 管理端**

| 类别 | 技术 | 版本 | 用来做什么 |
|---|---|---|---|
| 运行环境 | **Node.js** | 14 或 16 | 安装依赖、启动开发网站。`package.json` 要求 8.11.1 及以上 |
| 页面框架 | **Vue** | 2.5.16 | 后台每一个页面 |
| 构建 | **Webpack** | 3.6.0 | 开发时热更新，默认端口 `8001` |
| 界面组件 | **Element UI** | 2.8.2 | 表格、表单、弹窗、菜单 |
| 页面跳转 | **Vue Router** | 3.0.1 | 登录页和各业务页的地址 |
| 状态 | **Vuex** | 3.0.1 | 记住登录状态 |
| 请求 | **Axios** | 0.17.1 | 把操作发给服务端 |

### **7.4 用户端**

| 类别 | 技术 | 版本 | 用来做什么 |
|---|---|---|---|
| 框架 | **uni-app**（Vue 2） | Vue 2 | 同一套页面可运行到浏览器、微信小程序 |
| 开发工具 | **HBuilderX** | 正式版 | 打开 `user` 目录，运行到 Chrome 或微信开发者工具 |
| 界面组件 | **uView UI** | 2.0.36 | 按钮、输入框、导航栏、弹窗。不负责付款 |
| 应用名 | 汽车维修 | 见 `manifest.json` | 底部栏目：首页、我的 |
| 微信小程序 | 微信开发者工具 | 可选 | 要自己的小程序 AppId 才能真机预览 |

## **8. 开源协议**

<div align="center">

本仓库使用 **Apache License 2.0**

全文见 [LICENSE](LICENSE)

</div>

## **9. 社区与支持**

运行、二次开发或商务合作，可以联系 **省钱兄科技**。

使用过程中如果接口起不来、页面打不开，先按本文 **4. 快速开始** 和 `docs` 里的运行教程排查。短信、微信、支付宝等密钥需要自行申请，并在管理端系统配置中填写。仍解决不了时，可通过官方渠道说明你的环境和报错。

当前项目正在测试中，如遇到 BUG，可自行修复或者留言反馈，我们将第一时间进行版本迭代。  
欢迎一起交流学习。开源是把源码开放出来，具体落地、定制和长期维护仍由服务来承接。

<div align="center">

<img src="docs/images/community-qr.jpg" alt="省钱兄科技二维码" width="220" />

**省钱兄科技**

</div>
