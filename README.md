# user-lab

软件工程实训个人项目：基于 Spring Boot、MyBatis、MySQL、Spring Security 与 Vue 3 的用户管理及学习搭子原型。

## 项目结构

- `backend/`：Spring Boot 后端，包含用户 CRUD、登录认证、JWT、RBAC 权限控制、课程资料检索与问答接口。
- `frontend/`：Vue 3 + Vite + Axios 前端，包含用户管理、登录和“学习搭子”问答页面。
- `.github/`：Pull Request 模板与 GitHub Actions 持续集成工作流。
- `backend/sql/`：建库建表与账号权限初始化脚本。
- `backend/knowledge/course.txt`：学习搭子使用的课程资料片段。

## 本地运行

后端需要 JDK 17、Maven 3.9+ 与 MySQL 8。运行前在终端设置环境变量：

```powershell
$env:DB_URL = 'jdbc:mysql://localhost:3306/user_lab?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai'
$env:DB_USER = 'labuser'
$env:DB_PASSWORD = '你的数据库口令'
$env:SERVER_PORT = '8080'
$env:JWT_SECRET_B64 = 'Base64 编码的随机密钥'
```

学习搭子相关配置：

```powershell
$env:LLM_URL = 'https://你的模型服务地址/v1/chat/completions'
$env:LLM_MODEL = '你的模型名称'
$env:LLM_API_KEY = '你的模型服务密钥'
```

构建与启动后端：

```powershell
cd backend
mvn clean package
java -jar target/backend-0.0.1-SNAPSHOT.jar
```

前端需要 Node.js 与 npm：

```powershell
cd frontend
npm ci
npm run dev
```

前端接口地址通过 `.env.development.local` 或 `.env.production.local` 中的 `VITE_API_BASE` 配置。

## 持续集成

`.github/workflows/ci.yml` 在推送到 `main`、`feature/**` 以及针对 `main` 的 Pull Request 时运行两个任务：

- `backend`：JDK 17，执行 `mvn --batch-mode test`。
- `frontend`：Node.js 22，执行 `npm ci` 与 `npm run build`。

CI 仅覆盖后端单元测试和前端构建，不连接真实 MySQL，也不执行浏览器联调。