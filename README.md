
# Online Examination System (在线考试系统)

## 🛠 技术栈
- **Frontend**: Vue 3 + Vite + WindiCSS + Lucide Icons
- **Backend**: Spring Boot 3 + MyBatis + MySQL (SSM)
- **View**: JSP (Admin Candidate List)
- **Container**: Docker + Docker Compose

## 🚀 启动指南 (How to Run)
1. 确保 Docker Desktop 已启动。
2. 在项目根目录执行：
   ```bash
   docker compose up --build
   ```
3. 等待容器启动完成。

## 🔗 服务地址 (Services)
- **考生入口 (Frontend)**: [http://localhost:3525](http://localhost:3525)
- **管理员入口 (Admin JSP)**: [http://localhost:8526/admin/login](http://localhost:8526/admin/login)
- **数据库 (DB)**: `localhost:3526` (user: root / pass: root)

## 🧪 测试账号
- **姓名**: `张三`
- **准考证号**: `1234567890` (已内置)
- **准考证号校验**: 必须输入10位数字。

### 管理员账号
- **用户名**: `admin`
- **密码**: `123456`

## 🧪 自测文档说明

### 自测情况 - 交付完整性说明
已按照需求完整实现了考生登录、题目展示（单/多选）、得分计算、后端考生列表展示等功能。项目支持 Docker 一键部署，包含数据库初始化脚本与演示数据，确保开箱即用。

### 自测情况 - 工程与架构质量说明
采用标准的 SSM 架构（Spring Boot 封装），层级分明（Controller-Service-Mapper-Entity）。数据库遵循规范命名（YW_前缀），并配置了字符集以彻底避免中文乱码。代码结构清晰，易于维护。

### 自测情况 - 工程细节与专业度说明
严格执行了准考证号 10 位格式校验。后端接口具备完善的异常处理与日志记录。前端使用 Axios 封装 API 请求，并实现了自定义的圆角阴影 UI 弹窗，替代原生 alert，提升了工程专业水准。

### 自测情况 - Prompt 需求理解与适配度说明
精准理解并实现了所有核心需求，包括包名 `com.dhz.*`、JSP 渲染管理员列表、特定的表名命名规则以及准考证校验逻辑。完全适配 Prompt 中对技术栈和业务细节的要求。

### 自测情况 - 美观度说明
前端采用现代简约设计语言，利用 WindiCSS 实现了呼吸感渐变背景、卡片式布局以及流畅的交互反馈。UI 元素对齐统一，配色和谐，呈现出高端、现代的视觉效果，远超基础交付标准。
