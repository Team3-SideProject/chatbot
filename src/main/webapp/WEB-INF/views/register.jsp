<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>회원가입 - Chatbot</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <div class="auth-wrapper">
        <div class="auth-card">
            <h1 class="auth-logo">Chatbot</h1>
            <p class="auth-subtitle">새로운 계정을 생성하여 대화를 시작해 보세요</p>
            
            <%-- 에러 또는 알림 메시지 표시 --%>
            <c:if test="${not empty error}">
                <div class="error-msg" style="display: block;">
                    <c:out value="${error}" />
                </div>
            </c:if>

            <form action="/register" method="post" class="auth-form" id="registerForm">
                <div class="form-group">
                    <label for="username">아이디</label>
                    <input type="text" id="username" name="username" class="form-input" placeholder="새로운 아이디를 입력하세요" required autocomplete="username">
                </div>
                <div class="form-group">
                    <label for="password">비밀번호</label>
                    <input type="password" id="password" name="password" class="form-input" placeholder="비밀번호를 입력하세요" required autocomplete="new-password">
                </div>
                <div class="form-group">
                    <label for="confirmPassword">비밀번호 확인</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="form-input" placeholder="비밀번호를 다시 입력하세요" required autocomplete="new-password">
                </div>
                <button type="submit" class="auth-btn">회원가입</button>
            </form>
            
            <div class="auth-footer">
                이미 계정이 있으신가요? <a href="/" class="auth-link">로그인</a>
            </div>
        </div>
    </div>
</body>
</html>
