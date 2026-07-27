<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>chatbot</title>
</head>
<body>
<h1>chatbot</h1>
<section>
    <form method="post">
        <input name="title" placeholder="title"/>
        <button>create</button>
    </form>
</section>
<section>
   <c:forEach items="${chatRooms}" var="chatRoom">
       <p>${chatRoom.title}</p>
   </c:forEach>
</section>
</body>
</html>