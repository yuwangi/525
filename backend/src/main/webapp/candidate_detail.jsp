<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>考生详情 - ${candidate.name}</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0ea5e9;
            --bg: #f8fbff;
            --card-bg: rgba(255, 255, 255, 0.8);
            --text-main: #1e293b;
            --text-muted: #64748b;
        }

        body {
            background-color: var(--bg);
            background-image: 
                radial-gradient(at 0% 0%, rgba(14, 165, 233, 0.05) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(99, 102, 241, 0.05) 0px, transparent 50%);
            min-height: 100vh;
            font-family: 'Plus Jakarta Sans', -apple-system, sans-serif;
            padding: 40px 20px;
            color: var(--text-main);
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .back-link {
            text-decoration: none;
            color: var(--text-muted);
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .back-link:hover {
            color: var(--primary);
        }

        .info-card {
            background: var(--card-bg);
            padding: 24px;
            border-radius: 16px;
            border: 1px solid rgba(255, 255, 255, 0.7);
            margin-bottom: 30px;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .info-item label {
            display: block;
            color: var(--text-muted);
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            margin-bottom: 4px;
        }

        .info-item div {
            font-size: 18px;
            font-weight: 700;
        }

        .record-card {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 24px;
            border: 1px solid rgba(255, 255, 255, 0.7);
        }

        .question-item {
            padding: 20px 0;
            border-bottom: 1px solid #e2e8f0;
        }

        .question-item:last-child {
            border-bottom: none;
        }

        .q-title {
            font-weight: 700;
            margin-bottom: 15px;
            font-size: 16px;
        }

        .q-meta {
            display: grid;
            grid-template-columns: 1fr 1fr 100px;
            gap: 15px;
            font-size: 14px;
            background: rgba(241, 245, 249, 0.5);
            padding: 15px;
            border-radius: 8px;
        }

        .answer-label {
            font-weight: 600;
            color: var(--text-muted);
            margin-right: 5px;
        }

        .correct {
            color: #166534;
            font-weight: 700;
        }

        .wrong {
            color: #991b1b;
            font-weight: 700;
        }
        
        .badge {
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            display: inline-block;
            text-align: center;
        }
        
        .badge-correct {
            background: #dcfce7;
            color: #166534;
        }
        
        .badge-wrong {
            background: #fee2e2;
            color: #991b1b;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <a href="/admin/candidates" class="back-link">← 返回列表</a>
            <h1>答题详情</h1>
        </div>

        <div class="info-card">
            <div class="info-item">
                <label>考生姓名</label>
                <div>${candidate.name}</div>
            </div>
            <div class="info-item">
                <label>准考证号</label>
                <div>${candidate.ticketNumber}</div>
            </div>
            <div class="info-item">
                <label>最终得分</label>
                <div style="color: var(--primary); font-size: 24px;">${candidate.score}</div>
            </div>
        </div>

        <div class="record-card">
            <h3>答题记录</h3>
            <c:if test="${empty records}">
                <div style="padding: 40px; text-align: center; color: var(--text-muted);">
                    该考生暂无答题记录
                </div>
            </c:if>
            <c:forEach items="${records}" var="r" varStatus="status">
                <c:set var="q" value="${questionMap[r.questionId]}"/>
                <div class="question-item">
                    <div class="q-title">
                        ${status.index + 1}. ${q.content} 
                        <span style="font-size: 12px; color: var(--text-muted); font-weight: normal;">(${q.score}分)</span>
                    </div>
                    <div class="q-meta">
                        <div>
                            <span class="answer-label">考生答案:</span>
                            <span class="${r.isCorrect ? 'correct' : 'wrong'}">${r.selectedAnswer}</span>
                        </div>
                        <div>
                            <span class="answer-label">正确答案:</span>
                            <span>${q.answer}</span>
                        </div>
                        <div>
                            <span class="badge ${r.isCorrect ? 'badge-correct' : 'badge-wrong'}">
                                ${r.isCorrect ? '正确' : '错误'}
                            </span>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>
