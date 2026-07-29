<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>대화 목록 - Chatbot</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <div class="app-container">
        <!-- 사이드바 -->
        <aside class="sidebar" id="sidebar">
            <div class="sidebar-header">
                <!-- JS 없이 새 채팅방 페이지로 이동 -->
                <a href="/chat" class="new-chat-btn" style="text-decoration: none;">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="12" y1="5" x2="12" y2="19"></line>
                        <line x1="5" y1="12" x2="19" y2="12"></line>
                    </svg>
                    새 채팅방 열기
                </a>
            </div>
            
            <div class="chat-list-container">
                <%-- DB에서 불러온 예전 채팅방 리스트 --%>
                <c:choose>
                    <c:when test="${not empty chatRooms}">
                        <c:forEach var="room" items="${chatRooms}">
                            <a href="/chat/room?roomId=${room.id}" class="chat-item">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                                </svg>
                                <span class="chat-title"><c:out value="${room.title}" /></span>
                            </a>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <!-- 임시 Mock 채팅방 목록 표시 -->
                        <a href="${pageContext.request.contextPath}/chat/room?roomId=mock_1" class="chat-item">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                            </svg>
                            <span class="chat-title">스프링 부트 쇼핑몰 프로젝트 개발</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/chat/room?roomId=mock_2" class="chat-item">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                            </svg>
                            <span class="chat-title">React vs Vue 프레임워크 비교 질문</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/chat/room?roomId=mock_3" class="chat-item">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                            </svg>
                            <span class="chat-title">데이터베이스 인덱스 튜닝 가이드</span>
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="sidebar-footer">
                <div class="user-profile">
                    <div class="user-avatar">
                        <c:out value="${not empty sessionScope.username ? sessionScope.username.substring(0, 1).toUpperCase() : 'U'}" />
                    </div>
                    <div class="user-name">
                        <c:out value="${not empty sessionScope.username ? sessionScope.username : '사용자'}" />
                    </div>
                </div>
                <form action="/logout" method="post" style="margin: 0; display: inline;">
                    <button type="submit" class="logout-btn" title="로그아웃">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                            <polyline points="16 17 21 12 16 7"></polyline>
                            <line x1="21" y1="12" x2="9" y2="12"></line>
                        </svg>
                    </button>
                </form>
            </div>
        </aside>

        <!-- 메인 콘텐츠 영역 (새 대화 작성 / 환영 화면) -->
        <main class="chat-main">
            <!-- 모바일 헤더 (JS 없음으로 토글 미지원, 단순 헤더 타이틀 제공) -->
            <div class="chat-header">
                <div class="chat-header-title">새로운 대화</div>
            </div>

            <!-- 대화 영역 (환영 메시지 및 가이드) -->
            <div class="chat-content">
                <div class="welcome-container">
                    <div class="welcome-logo">
                        <svg viewBox="0 0 24 24">
                            <path d="M12 2L2 22h20L12 2zm0 3.99L19.53 19H4.47L12 5.99zM13 16h-2v2h2v-2zm0-6h-2v4h2v-4z"/>
                        </svg>
                    </div>
                    <h2 class="welcome-title">오늘 어떤 도움이 필요하신가요?</h2>
                    <!-- 공백 유지용 빈 영역 -->
                    <div style="height: 250px;"></div>
                </div>
            </div>

            <!-- 대화 입력창 -->
            <div class="chat-input-area">
                <div class="input-box-wrapper">
                    <!-- JS 없이 폼 제출 (엔터는 TextArea 특성상 줄바꿈이므로 전송버튼 유도) -->
                    <form id="startChatForm" action="${pageContext.request.contextPath}/chat/room" method="post" style="width: 100%; display: flex; position: relative;">
                        <textarea id="promptInput" name="content" class="input-box" placeholder="여기에 대화를 시작할 메시지를 입력하세요..." rows="3" required style="padding-right: 50px;"></textarea>
                        <button type="submit" class="send-msg-btn" id="sendBtn" style="bottom: 15px; color: var(--accent-color);">
                            <svg viewBox="0 0 24 24">
                                <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/>
                            </svg>
                        </button>
                    </form>
                </div>
                <div class="disclaimer-text">Chatbot은 오류를 범할 수 있으므로, 중요하거나 민감한 정보는 더블체크 하시기 바랍니다.</div>
            </div>
        </main>
    </div>
</body>
</html>
