<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>chatbot</title>
</head>
<body>
<h1>chatbot</h1>
<section>
    <c:choose>
        <c:when test="${not empty currentRoom}">
            <form
                    method="post"
                    action="${pageContext.request.contextPath}/chat/${currentRoom.id}/messages"
            >
            <textarea
                    name="content"
                    placeholder="메시지를 입력하세요."
                    required
            ></textarea>
                <button type="submit">전송</button>
            </form>
        </c:when>
        <c:otherwise>
            <form
                    method="post"
                    action="${pageContext.request.contextPath}/chat"
            >
            <textarea
                    name="content"
                    placeholder="새 채팅을 시작하세요."
                    required
            ></textarea>
                <button type="submit">전송</button>
            </form>
        </c:otherwise>
    </c:choose>
</section>
<section>
    <c:forEach items="${messages}" var="message">
        <div>
            <c:out value="${message.content}"/>
        </div>
    </c:forEach>
</section>
</body>
</html>