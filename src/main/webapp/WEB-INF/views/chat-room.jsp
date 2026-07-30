<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose>
            <c:when test="${not empty currentRoom}">
                <c:out value="${currentRoom.title}" />
            </c:when>
            <c:otherwise>새로운 대화</c:otherwise>
        </c:choose>
        - Chatbot
    </title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <!-- Marked.js for Markdown parsing -->
    <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
    <!-- DOMPurify to prevent XSS -->
    <script src="https://cdn.jsdelivr.net/npm/dompurify@3.0.8/dist/purify.min.js"></script>
</head>
<body>
<c:set var="isRoomActive" value="${not empty currentRoom}" />

<div class="app-container">
    <!-- 사이드바 -->
    <aside class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <!-- JS 없이 새 채팅방으로 이동 (쿼리 파라미터나 방 번호 없이 이동하여 환영 화면 로드) -->
            <a href="${pageContext.request.contextPath}/chat" class="new-chat-btn" style="text-decoration: none;">
                <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                새 채팅방 열기
            </a>
        </div>

        <div class="chat-list-container">
            <%-- DB에서 불러온 예전 채팅방 리스트 --%>
            <c:forEach var="room" items="${chatRooms}">
                <a href="${pageContext.request.contextPath}/chat/room?roomId=${room.id}#bottom"
                   class="chat-item <c:if test='${not empty currentRoom && room.id eq currentRoom.id}'>active</c:if> font-semibold">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                    </svg>
                    <span class="chat-title"><c:out value="${room.title}" /></span>
                </a>
            </c:forEach>
            <c:if test="${empty chatRooms}">
                <div class="chat-item">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                    </svg>
                    <span class="chat-title">저장된 대화가 없습니다</span>
                </div>
            </c:if>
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
            <form action="${pageContext.request.contextPath}/logout" method="post" style="margin: 0; display: inline;">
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

    <!-- 메인 콘텐츠 영역 -->
    <main class="chat-main">
        <!-- 채팅방 상단 헤더 -->
        <div class="chat-header">
            <div class="chat-header-title" id="roomTitleHeader">
                <c:choose>
                    <c:when test="${isRoomActive}">
                        <%-- 활성화된 방이 있을 때: 대화 메시지 기록 표시 --%>
                        <div class="chat-scroll-container" id="messageList">
                            <c:forEach var="msg" items="${messages}">
                                <div class="message-row ${msg.role == 'USER' ? 'user' : 'bot'}">
                                    <div class="message-avatar ${msg.role == 'USER' ? 'user' : 'bot'}">
                                        <c:choose>
                                            <c:when test="${msg.role == 'USER'}">
                                                <c:out value="${not empty sessionScope.username ? sessionScope.username.substring(0, 1).toUpperCase() : 'U'}" />
                                            </c:when>
                                            <c:otherwise>
                                                <svg viewBox="0 0 24 24" width="18" height="18" fill="white">
                                                    <path d="M12 2L2 22h20L12 2zm0 3.99L19.53 19H4.47L12 5.99zM13 16h-2v2h2v-2zm0-6h-2v4h2v-4z"/>
                                                </svg>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="message-bubble"><c:choose><c:when test="${msg.role == 'USER'}"><p><c:out value="${msg.content}" /></p></c:when><c:otherwise><div class="markdown-raw" style="display:none;"><c:out value="${msg.content}" /></div><div class="markdown-rendered"></div></c:otherwise></c:choose></div>
                                </div>
                                <div class="message-bubble"><c:choose><c:when test="${msg.role == 'USER'}"><p><c:out value="${msg.content}" /></p></c:when><c:otherwise><div class="markdown-raw" style="display:none;"><c:out value="${msg.content}" /></div><div class="markdown-rendered"></div></c:otherwise></c:choose></div>
                            </div>
                        </c:forEach>
                        <c:if test="${empty messages}">
                            <div class="disclaimer-text">아직 메시지가 없습니다.</div>
                        </c:if>

                        <!-- JS 없이 페이지 로드 후 자동 스크롤을 시키기 위한 타겟 앵커 -->
                        <div id="bottom"></div>
                    </div>
                </c:when>
                <c:otherwise>
                    <%-- 활성화된 방이 없을 때: 웰컴 화면 표시 --%>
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
                </c:otherwise>
            </c:choose>
        </div>

        <!-- 대화 입력창 -->
        <div class="chat-input-area">
            <div class="input-box-wrapper">
                <c:choose>
                    <c:when test="${not empty currentRoom}">
                        <%-- 활성화된 채팅방이 있을 때: 메시지 전송 --%>
                        <form action="${pageContext.request.contextPath}/chat/room/messages" method="post" style="width: 100%; display: flex; position: relative;">
                            <!-- 현재 방 ID를 전송하기 위한 hidden 필드 -->
                            <input type="hidden" name="roomId" value="${currentRoomId != null ? currentRoomId : param.roomId}">

                            <textarea id="chatInput" name="content" class="input-box" placeholder="메시지를 입력하세요..." rows="3" required style="padding-right: 50px;"></textarea>
                            <button type="submit" class="send-msg-btn" id="sendBtn" style="bottom: 15px; color: var(--accent-color);">
                                <svg viewBox="0 0 24 24">
                                    <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/>
                                </svg>
                            </button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <%-- 활성화된 채팅방이 없을 때: 새로운 대화 시작 (방 생성 및 첫 메시지) --%>
                        <form id="startChatForm" action="${pageContext.request.contextPath}/chat/room" method="post" style="width: 100%; display: flex; position: relative;">
                            <!-- DTO 매핑 필드명은 content로 설정 -->
                            <textarea id="promptInput" name="content" class="input-box" placeholder="여기에 대화를 시작할 메시지를 입력하세요..." rows="3" required style="padding-right: 50px;"></textarea>
                            <button type="submit" class="send-msg-btn" id="sendBtn" style="bottom: 15px; color: var(--accent-color);">
                                <svg viewBox="0 0 24 24">
                                    <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/>
                                </svg>
                            </button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="disclaimer-text">Chatbot은 오류를 범할 수 있으므로, 중요하거나 민감한 정보는 더블체크 하시기 바랍니다.</div>
        </div>
    </main>
</div>
<script>
    document.addEventListener("DOMContentLoaded", function() {
        // 마크다운 렌더링 함수
        function renderMarkdown() {
            const rawElements = document.querySelectorAll(".markdown-raw");
            rawElements.forEach(function(rawEl) {
                const renderedEl = rawEl.nextElementSibling;
                if (renderedEl && renderedEl.classList.contains("markdown-rendered") && !renderedEl.dataset.rendered) {
                    const rawMarkdown = rawEl.textContent || rawEl.innerText;
                    // marked로 파싱 및 DOMPurify로 XSS 보호
                    const parsedHtml = DOMPurify.sanitize(marked.parse(rawMarkdown));
                    renderedEl.innerHTML = parsedHtml;
                    renderedEl.dataset.rendered = "true";
                }
            });
        }

        // 초기 렌더링 실행
        renderMarkdown();

                                <textarea id="chatInput" name="content" class="input-box" placeholder="메시지를 입력하세요..." rows="3" required style="padding-right: 50px;"></textarea>
                                <button type="submit" class="send-msg-btn" id="sendBtn" style="bottom: 15px; color: var(--accent-color);">
                                    <svg viewBox="0 0 24 24">
                                        <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/>
                                    </svg>
                                </button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <%-- 활성화된 채팅방이 없을 때: 새로운 대화 시작 (방 생성 및 첫 메시지) --%>
                            <form id="startChatForm" action="${pageContext.request.contextPath}/chat/room" method="post" style="width: 100%; display: flex; position: relative;">
                                <!-- DTO 매핑 필드명은 content로 설정 -->
                                <textarea id="promptInput" name="content" class="input-box" placeholder="여기에 대화를 시작할 메시지를 입력하세요..." rows="3" required style="padding-right: 50px;"></textarea>
                                <button type="submit" class="send-msg-btn" id="sendBtn" style="bottom: 15px; color: var(--accent-color);">
                                    <svg viewBox="0 0 24 24">
                                        <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/>
                                    </svg>
                                </button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="disclaimer-text">Chatbot은 오류를 범할 수 있으므로, 중요하거나 민감한 정보는 더블체크 하시기 바랍니다.</div>
            </div>
        </main>
    </div>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            // 마크다운 렌더링 함수
            function renderMarkdown() {
                const rawElements = document.querySelectorAll(".markdown-raw");
                rawElements.forEach(function(rawEl) {
                    const renderedEl = rawEl.nextElementSibling;
                    if (renderedEl && renderedEl.classList.contains("markdown-rendered") && !renderedEl.dataset.rendered) {
                        const rawMarkdown = rawEl.textContent || rawEl.innerText;
                        // marked로 파싱 및 DOMPurify로 XSS 보호
                        const parsedHtml = DOMPurify.sanitize(marked.parse(rawMarkdown));
                        renderedEl.innerHTML = parsedHtml;
                        renderedEl.dataset.rendered = "true";
                    }
                });
            }

            // 초기 렌더링 실행
            renderMarkdown();

            // 페이지 로딩 후 맨 아래로 스크롤 이동
            const messageList = document.getElementById("messageList");
            if (messageList) {
                messageList.scrollTop = messageList.scrollHeight;
            }
        });
    </script>
</body>
</html>