package org.example.chatbot.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.LoginRequest;
import org.example.chatbot.controller.RegisterRequest; // Add import for RegisterRequest
import org.example.chatbot.dto.LoginRequest;
import org.example.chatbot.entity.member.Member;
import org.example.chatbot.service.LoginService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
public class LoginController {
    private final LoginService loginService;

    @PostMapping("/login")
    public ResponseEntity<String> login(@RequestBody LoginRequest request, HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse) {
        Member member = loginService.login(request.getUsername(), request.getPassword());

        HttpSession session = httpServletRequest.getSession(true);
        session.setAttribute("loginMember", member.getUsername());

        return ResponseEntity.ok("로그인 성공");
    }

    @PostMapping("/register") // New registration endpoint
    public ResponseEntity<String> register(@RequestBody RegisterRequest request) {
        try {
            loginService.register(request.getUsername(), request.getPassword());
            return ResponseEntity.ok("회원가입 성공");
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(e.getMessage()); // Handle existing username case
        }
    }

    @PostMapping("/logout")
    public ResponseEntity<String> logout(HttpServletRequest httpServletRequest) {
        HttpSession session = httpServletRequest.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        return ResponseEntity.ok("로그아웃 성공");
    }
}
