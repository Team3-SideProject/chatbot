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
            <c:when test="${param.roomId == 'mock_1'}">스프링 부트 쇼핑몰 프로젝트 개발</c:when>
            <c:when test="${param.roomId == 'mock_2'}">React vs Vue 프레임워크 비교 질문</c:when>
            <c:when test="${param.roomId == 'mock_3'}">데이터베이스 인덱스 튜닝 가이드</c:when>
            <c:otherwise>새로운 대화</c:otherwise>
        </c:choose>
        - Chatbot
    </title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%-- 세션 활성화 여부 변수 설정 (DB 방 정보 또는 Mock 방 ID가 존재할 때 활성화) --%>
    <c:set var="isRoomActive" value="${not empty currentRoom or not empty param.roomId}" />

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
                <c:choose>
                    <c:when test="${not empty chatRooms}">
                        <c:forEach var="room" items="${chatRooms}">
                            <a href="${pageContext.request.contextPath}/chat/room?roomId=${room.id}#bottom"
                               class="chat-item <c:if test='${(not empty currentRoom && room.id eq currentRoom.id) || (empty currentRoom && room.id.toString() eq param.roomId)}'>active</c:if> font-semibold">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                                </svg>
                                <span class="chat-title"><c:out value="${room.title}" /></span>
                            </a>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <!-- 임시 Mock 채팅방 목록 표시 -->
                        <a href="${pageContext.request.contextPath}/chat/room?roomId=1#bottom"
                           class="chat-item <c:if test='${param.roomId == "mock_1"}'>active</c:if>">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                            </svg>
                            <span class="chat-title">스프링 부트 쇼핑몰 프로젝트 개발</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/chat/room?roomId=2#bottom"
                           class="chat-item <c:if test='${param.roomId == "mock_2"}'>active</c:if>">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                            </svg>
                            <span class="chat-title">React vs Vue 프레임워크 비교 질문</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/chat/room?roomId=3#bottom"
                           class="chat-item <c:if test='${param.roomId == "mock_3"}'>active</c:if>">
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
                        <c:when test="${not empty currentRoom}">
                            <c:out value="${currentRoom.title}" />
                        </c:when>
                        <c:when test="${param.roomId == 'mock_1'}">스프링 부트 쇼핑몰 프로젝트 개발</c:when>
                        <c:when test="${param.roomId == 'mock_2'}">React vs Vue 프레임워크 비교 질문</c:when>
                        <c:when test="${param.roomId == 'mock_3'}">데이터베이스 인덱스 튜닝 가이드</c:when>
                        <c:otherwise>새로운 대화</c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- 대화 메시지 목록 / 웰컴 화면 -->
            <div class="chat-content" id="chatContent">
                <c:choose>
                    <c:when test="${isRoomActive}">
                        <%-- 활성화된 방이 있을 때: 대화 메시지 기록 표시 --%>
                        <div class="chat-scroll-container" id="messageList">
                            <c:choose>
                                <c:when test="${not empty messages}">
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
                                            <div class="message-bubble">
                                                <p><c:out value="${msg.content}" /></p>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <%-- DB 데이터가 없고 Mock 데이터만 있을 때 --%>
                                    <c:choose>
                                        <c:when test="${param.roomId == 'mock_1'}">
                                            <div class="message-row user">
                                                <div class="message-avatar user">U</div>
                                                <div class="message-bubble">
                                                    <p>스프링 부트로 쇼핑몰 프로젝트를 시작하려는데, 엔티티 관계 설정을 어떻게 해야 할까요?</p>
                                                </div>
                                            </div>
                                            <div class="message-row bot">
                                                <div class="message-avatar bot">
                                                    <svg viewBox="0 0 24 24" width="18" height="18" fill="white">
                                                        <path d="M12 2L2 22h20L12 2zm0 3.99L19.53 19H4.47L12 5.99zM13 16h-2v2h2v-2zm0-6h-2v4h2v-4z"/>
                                                    </svg>
                                                </div>
                                                <div class="message-bubble">
                                                    <p>쇼핑몰 프로젝트의 핵심 엔티티는 크게 Member(회원), Item(상품), Order(주문), OrderItem(주문 상품)이 있습니다.
                            
        주요 연관관계는 다음과 같이 설계합니다:
        1. Member - Order : 일대다 (1:N) 관계
        2. Order - OrderItem : 일대다 (1:N) 관계
        3. Item - OrderItem : 일대다 (1:N) 관계
                            
        보통 주문과 상품은 다대다(N:M) 관계이지만, 실무에서는 주문 수량, 가격 등의 컬럼이 추가로 필요하기 때문에 주문 상품(OrderItem)이라는 중간 매핑 테이블 엔티티를 명시적으로 설계하여 다대다 관계를 일대다, 다대일 관계로 풀어서 설계하는 것이 좋습니다.</p>
                                                </div>
                                            </div>
                                        </c:when>
                                        <c:when test="${param.roomId == 'mock_2'}">
                                            <div class="message-row user">
                                                <div class="message-avatar user">U</div>
                                                <div class="message-bubble">
                                                    <p>신규 프로젝트에서 프론트엔드로 React와 Vue 중 무엇을 선택해야 할지 고민입니다.</p>
                                                </div>
                                            </div>
                                            <div class="message-row bot">
                                                <div class="message-avatar bot">
                                                    <svg viewBox="0 0 24 24" width="18" height="18" fill="white">
                                                        <path d="M12 2L2 22h20L12 2zm0 3.99L19.53 19H4.47L12 5.99zM13 16h-2v2h2v-2zm0-6h-2v4h2v-4z"/>
                                                    </svg>
                                                </div>
                                                <div class="message-bubble">
                                                    <p>React와 Vue는 각각 다른 장단점을 가지고 있으므로 프로젝트의 성격에 맞춰 선택하는 것이 좋습니다.
                            
        React의 장점:
        - 생태계가 가장 방대하며 관련 라이브러리 및 커뮤니티가 활성화되어 있습니다.
        - 컴포넌트 자유도가 높으며, 대규모 프로젝트의 아키텍처 수립에 유리합니다.
                            
        Vue의 장점:
        - HTML/CSS/JS가 파일 하나에 담겨있어 직관적이고 코드가 깔끔합니다.
        - 상태 관리(Pinia) 및 라우터 등의 공식 도구 지원이 매끄러워 초반 셋업 속도가 빠르고 입문 장벽이 낮습니다.
                            
        단순하고 빠른 프로토타이핑이나 적당한 중소 규모라면 Vue를, 거대한 글로벌 플랫폼 생태계와 인재 채용을 고려한다면 React를 고려해 보세요.</p>
                                                </div>
                                            </div>
                                        </c:when>
                                        <c:when test="${param.roomId == 'mock_3'}">
                                            <div class="message-row user">
                                                <div class="message-avatar user">U</div>
                                                <div class="message-bubble">
                                                    <p>조회 쿼리 속도가 너무 느린데 인덱스를 어떻게 설정해야 하나요?</p>
                                                </div>
                                            </div>
                                            <div class="message-row bot">
                                                <div class="message-avatar bot">
                                                    <svg viewBox="0 0 24 24" width="18" height="18" fill="white">
                                                        <path d="M12 2L2 22h20L12 2zm0 3.99L19.53 19H4.47L12 5.99zM13 16h-2v2h2v-2zm0-6h-2v4h2v-4z"/>
                                                    </svg>
                                                </div>
                                                <div class="message-bubble">
                                                    <p>데이터베이스의 인덱스(Index)는 책의 찾아보기와 같아서 튜닝할 때 매우 중요합니다. 다음 원칙에 따라 설계해보세요.
                            
        1. WHERE 조건절, JOIN 컬럼을 공략:
           가장 쿼리 조건으로 많이 쓰이는 컬럼을 선별합니다.
                            
        2. 카디널리티(Cardinality)가 높은 컬럼 선택:
           중복도가 낮고 유니크한 값이 많은 컬럼(예: 주민등록번호, ID)일수록 인덱스 성능이 우수합니다. 성별(남/여)처럼 중복도가 높은 컬럼은 단독 인덱스로 설정 시 효율이 극히 떨어집니다.
                            
        3. 다중 컬럼 인덱스(Composite Index) 생성 시 순서 주의:
           조건절에 '='로 자주 비교되는 카디널리티 높은 컬럼을 복합 인덱스의 앞쪽에 두어야 효율적입니다.
                            
        인덱스가 너무 많으면 INSERT/UPDATE/DELETE 등의 쓰기 성능이 저하되므로 한 테이블당 3~5개 이내로 유지하는 것이 좋습니다.</p>
                                                </div>
                                            </div>
                                        </c:when>
                                    </c:choose>
                                </c:otherwise>
                            </c:choose>
                            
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
                        <c:when test="${isRoomActive}">
                            <%-- 활성화된 채팅방이 있을 때: 메시지 전송 --%>
                            <form action="${not empty currentRoom ? pageContext.request.contextPath.concat('/chat/').concat(currentRoom.id).concat('/messages') : pageContext.request.contextPath.concat('/chat/room#bottom')}" method="post" style="width: 100%; display: flex; position: relative;">
                                <!-- 현재 방 ID를 전송하기 위한 hidden 필드 -->
                                <input type="hidden" name="roomId" value="${currentRoom != null ? currentRoom.id : param.roomId}">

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
                            <form id="startChatForm" action="${pageContext.request.contextPath}/chat" method="post" style="width: 100%; display: flex; position: relative;">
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
</body>
</html>
