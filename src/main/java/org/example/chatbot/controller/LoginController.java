package org.example.chatbot.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.LoginRequest;
import org.example.chatbot.dto.RegisterRequest;
import org.example.chatbot.entity.member.Member;
import org.example.chatbot.service.LoginService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.Objects;

@Controller
@RequiredArgsConstructor
public class LoginController {
    private final LoginService loginService;

    @PostMapping("/login")
    public String login(
            @ModelAttribute LoginRequest request,
            HttpServletRequest httpServletRequest,
            Model model
    ) {
        try {
            Member member = loginService.login(request.getUsername(), request.getPassword());

            HttpSession session = httpServletRequest.getSession(true);
            session.setAttribute("memberId", member.getId());
            session.setAttribute("loginMember", member.getUsername());
            session.setAttribute("username", member.getUsername());

            return "redirect:/chat";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "index";
        }
    }

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(@ModelAttribute RegisterRequest request, Model model) {
        if (!Objects.equals(request.getPassword(), request.getConfirmPassword())) {
            model.addAttribute("error", "비밀번호가 일치하지 않습니다.");
            return "register";
        }

        try {
            loginService.register(request.getUsername(), request.getPassword());
            return "redirect:/";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "register";
        }
    }

    @PostMapping("/logout")
    public String logout(HttpServletRequest httpServletRequest) {
        HttpSession session = httpServletRequest.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        return "redirect:/";
    }
}
