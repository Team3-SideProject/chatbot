# Chatbot

Spring Boot, JSP, PostgreSQL, Spring AI로 만든 웹 챗봇입니다. 회원가입과 로그인, 사용자별 채팅방, AI 답변 저장 기능을 제공합니다.

## 실행 방법

필요 환경:

- Java 17 이상
- PostgreSQL

`.env.example`을 참고해 프로젝트 루트에 `.env`를 작성합니다.

```properties
DB_HOST=
DB_PORT=5432
DB_NAME=
DB_USERNAME=
DB_PASSWORD=
GROQ_API_KEY=
GEMINI_API_KEY=
```

애플리케이션을 실행합니다.

```bash
./mvnw spring-boot:run
```

기본 주소는 `http://localhost:8080`입니다.

## Docker

```bash
docker build -t chatbot .
docker run --env-file .env -p 8080:8080 -e PORT=8080 chatbot
```

Render에서는 Runtime을 `Docker`로 선택하고 위 환경변수를 등록하면 됩니다.

> 현재 `spring.jpa.hibernate.ddl-auto=create`이므로 애플리케이션 실행 시 기존 DB 테이블과 데이터가 다시 생성됩니다.
