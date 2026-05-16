
<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>后台管理 - 在线考试系统</title>
    <!-- Use a modern font -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0ea5e9;
            --primary-dark: #0284c7;
            --bg: #f8fbff;
            --card-bg: rgba(255, 255, 255, 0.8);
            --text-main: #1e293b;
            --text-muted: #64748b;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', -apple-system, sans-serif;
        }

        body {
            background-color: var(--bg);
            background-image: 
                radial-gradient(at 0% 0%, rgba(14, 165, 233, 0.05) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(99, 102, 241, 0.05) 0px, transparent 50%);
            min-height: 100vh;
            color: var(--text-main);
            padding: 40px 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 40px;
            padding: 0 10px;
        }

        h1 {
            font-size: 32px;
            font-weight: 800;
            letter-spacing: -0.025em;
            color: #0f172a;
        }

        .header p {
            color: var(--text-muted);
            font-size: 14px;
            margin-top: 4px;
            font-weight: 500;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.5);
            padding: 24px;
            border-radius: 24px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -2px rgba(0, 0, 0, 0.05);
        }

        .stat-label {
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 800;
            color: var(--primary-dark);
        }

        .card {
            background: var(--card-bg);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.7);
            border-radius: 32px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        th {
            background-color: rgba(241, 245, 249, 0.5);
            padding: 16px 24px;
            text-align: left;
            font-size: 12px;
            font-weight: 700;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 1px solid rgba(226, 232, 240, 0.8);
        }

        td {
            padding: 20px 24px;
            font-size: 14px;
            border-bottom: 1px solid rgba(226, 232, 240, 0.5);
            vertical-align: middle;
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:hover td {
            background-color: rgba(241, 245, 249, 0.3);
        }

        .candidate-name {
            font-weight: 700;
            color: #0f172a;
        }

        .ticket-no {
            font-family: 'JetBrains Mono', monospace;
            background: #f1f5f9;
            padding: 4px 10px;
            border-radius: 8px;
            font-size: 13px;
            color: #475569;
            font-weight: 600;
        }

        .score-badge {
            display: inline-flex;
            align-items: center;
            padding: 6px 16px;
            background: linear-gradient(135deg, var(--primary), #6366f1);
            color: white;
            border-radius: 12px;
            font-weight: 800;
            font-size: 16px;
            box-shadow: 0 4px 12px rgba(14, 165, 233, 0.2);
        }

        .status-pill {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            font-size: 12px;
            font-weight: 700;
            border-radius: 9999px;
        }

        .status-completed {
            background-color: #dcfce7;
            color: #166534;
        }

        .status-pending {
            background-color: #fef9c3;
            color: #854d0e;
        }

        .time-text {
            color: var(--text-muted);
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .empty-state {
            padding: 80px 0;
            text-align: center;
            color: var(--text-muted);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <h1>考生管理面板</h1>
                <p>实时监控考试进度与考生成绩数据</p>
            </div>
            <div>
                <span style="font-size: 12px; font-weight: 700; color: var(--primary); margin-right: 15px;">SYSTEM ONLINE</span>
                <a href="/admin/logout" style="font-size: 14px; font-weight: 600; color: #ef4444; text-decoration: none;">退出登录</a>
            </div>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">总报考人数</div>
                <div class="stat-value"><c:out value="${fn:length(candidates)}"/></div>
            </div>
            <div class="stat-card">
                <div class="stat-label">已完成考试</div>
                <div class="stat-value">
                    <c:set var="completedCount" value="0"/>
                    <c:forEach items="${candidates}" var="c">
                        <c:if test="${c.status == 1}"><c:set var="completedCount" value="${completedCount + 1}"/></c:if>
                    </c:forEach>
                    ${completedCount}
                </div>
            </div>
        </div>

        <div class="card">
            <table>
                <thead>
                    <tr>
                        <th>考生姓名</th>
                        <th>准考证号</th>
                        <th>最终得分</th>
                        <th>通过状态</th>
                        <th>完成时间</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty candidates}">
                        <tr>
                            <td colspan="6" class="empty-state">
                                暂无考生记录
                            </td>
                        </tr>
                    </c:if>
                    <c:forEach items="${candidates}" var="c">
                        <tr>
                            <td>
                                <div class="candidate-name">${c.name}</div>
                            </td>
                            <td>
                                <span class="ticket-no">${c.ticketNumber}</span>
                            </td>
                            <td>
                                <div class="score-badge">${c.score}</div>
                            </td>
                            <td>
                                <span class="status-pill ${c.status == 1 ? 'status-completed' : 'status-pending'}">
                                    ${c.status == 1 ? '已提交' : '进行中'}
                                </span>
                            </td>
                            <td>
                                <div class="time-text">
                                    <c:choose>
                                        <c:when test="${not empty c.examTime}">
                                            <fmt:parseDate value="${c.examTime}" pattern="yyyy-MM-dd'T'HH:mm:ss" var="parsedDate" type="both" />
                                            <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm" />
                                        </c:when>
                                        <c:otherwise>—</c:otherwise>
                                    </c:choose>
                                </div>
                            </td>
                            <td>
                                <a href="/admin/candidate/${c.id}" style="color: var(--primary); font-weight: 600; text-decoration: none;">查看详情</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
