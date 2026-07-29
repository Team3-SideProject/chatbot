package org.example.chatbot.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor; // RequiredArgsConstructor import 추가
import org.example.chatbot.dto.LoginRequest;
import org.example.chatbot.entity.member.Member;
import org.example.chatbot.service.LoginService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController; // RestController import 추가

// LoginRequest DTO는 별도로 정의해야 합니다.
// @Getter
// @Setter
// @NoArgsConstructor
// class LoginRequest {
//     private String username;
//     private String password;
// }

@RestController // REST 컨트롤러임을 명시
@RequiredArgsConstructor // LoginService 주입을 위한 생성자 자동 생성
public class LoginController {
    private final LoginService loginService;

    @PostMapping("/login")
    public ResponseEntity<String> login(@RequestBody LoginRequest request, HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse) { // HttpServletRequest 추가
        Member member = loginService.login(request.getUsername(), request.getPassword());

        HttpSession session = httpServletRequest.getSession(true);
        session.setAttribute("loginMember", member.getUsername());

        return ResponseEntity.ok("로그인 성공"); // 오타 수정
    }

    @PostMapping("/logout")
    public ResponseEntity<String> logout(HttpServletRequest httpServletRequest) {
        HttpSession session = httpServletRequest.getSession(false);
        if (session != null) {
            session.invalidate(); // 세션 만료
        }
        return ResponseEntity.ok("로그아웃 성공");
    }
}
