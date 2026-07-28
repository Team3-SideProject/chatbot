<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>로그인 - Chatbot</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <div class="auth-wrapper">
        <div class="auth-card">
            <h1 class="auth-logo">Chatbot</h1>
            <p class="auth-subtitle">계정에 로그인하여 대화를 시작하세요</p>
            
            <%-- 에러 메시지 표시 --%>
            <c:if test="${not empty error}">
                <div class="error-msg" style="display: block;">
                    <c:out value="${error}" />
                </div>
            </c:if>
            <c:if test="${not empty param.error}">
                <div class="error-msg" style="display: block;">
                    아이디 또는 비밀번호가 올바르지 않습니다.
                </div>
            </c:if>

            <form action="/login" method="post" class="auth-form" id="loginForm">
                <div class="form-group">
                    <label for="username">아이디</label>
                    <input type="text" id="username" name="username" class="form-input" placeholder="아이디를 입력하세요" required autocomplete="username">
                </div>
                <div class="form-group">
                    <label for="password">비밀번호</label>
                    <input type="password" id="password" name="password" class="form-input" placeholder="비밀번호를 입력하세요" required autocomplete="current-password">
                </div>
                <button type="submit" class="auth-btn">로그인</button>
            </form>
            
            <div class="auth-footer">
                계정이 없으신가요? <a href="/register" class="auth-link">회원가입</a>
            </div>
        </div>
    </div>
</body>
</html>
