<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理员登录 - 在线考试系统</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0ea5e9;
            --primary-dark: #0284c7;
            --bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border: #e2e8f0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', -apple-system, sans-serif;
        }

        body {
            background-color: var(--bg);
            height: 100vh;
            display: flex;
            overflow: hidden;
        }

        /* Left Side: Illustration */
        .hero-section {
            flex: 1.2;
            background-color: #0c0f1e;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            inset: 0;
            background: url('/images/login-bg.png') no-repeat center center;
            background-size: cover;
            opacity: 0.8;
        }

        .hero-content {
            position: relative;
            z-index: 10;
            color: white;
            max-width: 500px;
        }

        .hero-content h1 {
            font-size: 48px;
            font-weight: 800;
            line-height: 1.1;
            margin-bottom: 24px;
            letter-spacing: -0.02em;
        }

        .hero-content p {
            font-size: 18px;
            color: rgba(255, 255, 255, 0.7);
            line-height: 1.6;
        }

        /* Right Side: Login Form */
        .login-section {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
            background: white;
        }

        .login-container {
            width: 100%;
            max-width: 420px;
        }

        .login-header {
            margin-bottom: 40px;
        }

        .login-header h2 {
            font-size: 32px;
            font-weight: 800;
            color: var(--text-main);
            margin-bottom: 8px;
            letter-spacing: -0.01em;
        }

        .login-header p {
            color: var(--text-muted);
            font-weight: 500;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--text-main);
            font-size: 14px;
            font-weight: 600;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper input {
            width: 100%;
            padding: 14px 16px;
            background: #f8fafc;
            border: 1px solid var(--border);
            border-radius: 12px;
            font-size: 15px;
            color: var(--text-main);
            outline: none;
            transition: all 0.2s;
        }

        .input-wrapper input:focus {
            background: white;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(14, 165, 233, 0.1);
        }

        .btn-login {
            width: 100%;
            padding: 16px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 8px;
        }

        .btn-login:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(14, 165, 233, 0.25);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .error-message {
            background: #fef2f2;
            color: #ef4444;
            padding: 12px 16px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 24px;
            border: 1px solid rgba(239, 68, 68, 0.1);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .hint-box {
            margin-top: 40px;
            padding: 20px;
            background: #f8fafc;
            border-radius: 16px;
            border: 1px dashed var(--border);
        }

        .hint-title {
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            color: var(--text-muted);
            letter-spacing: 0.05em;
            margin-bottom: 8px;
            display: block;
        }

        .hint-content {
            font-size: 14px;
            color: var(--text-main);
            display: flex;
            justify-content: space-between;
        }

        .hint-item strong {
            color: var(--primary);
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .hero-section {
                display: none;
            }
        }
    </style>
</head>
<body>
    <div class="hero-section">
        <div class="hero-content">
            <h1>在线考试系统<br>管理后台</h1>
            <p>基于 Spring Boot 3 与 MyBatis 架构的现代化考试管理平台。支持实时监控、成绩分析与考生数据管理。</p>
        </div>
    </div>

    <div class="login-section">
        <div class="login-container">
            <div class="login-header">
                <h2>欢迎回来</h2>
                <p>请输入您的管理员凭据以继续</p>
            </div>

            <c:if test="${not empty error}">
                <div class="error-message">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                    ${error}
                </div>
            </c:if>

            <form action="/admin/login" method="post">
                <div class="form-group">
                    <label for="username">用户名</label>
                    <div class="input-wrapper">
                        <input type="text" id="username" name="username" required placeholder="admin" autocomplete="username">
                    </div>
                </div>

                <div class="form-group">
                    <label for="password">密码</label>
                    <div class="input-wrapper">
                        <input type="password" id="password" name="password" required placeholder="••••••••" autocomplete="current-password">
                    </div>
                </div>

                <button type="submit" class="btn-login">立即登录</button>
            </form>

            <div class="hint-box">
                <span class="hint-title">登录提示 (Internal Access Only)</span>
                <div class="hint-content">
                    <div class="hint-item">账号: <strong>admin</strong></div>
                    <div class="hint-item">密码: <strong>123456</strong></div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
