package org.example.chatbot.controller;

import org.example.chatbot.entity.member.Member;
import org.example.chatbot.service.LoginService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.request;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@ExtendWith(MockitoExtension.class)
class LoginControllerTest {

    @Mock
    private LoginService loginService;

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        mockMvc = MockMvcBuilders
                .standaloneSetup(new LoginController(loginService))
                .build();
    }

    @Test
    @DisplayName("회원가입 성공")
    void register_success() throws Exception {
        given(loginService.register("testuser", "1234"))
                .willReturn(new Member("testuser", "1234"));

        mockMvc.perform(post("/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {
                                  "username": "testuser",
                                  "password": "1234"
                                }
                                """))
                .andExpect(status().isOk())
                .andExpect(content().string("회원가입 성공"));
    }

    @Test
    @DisplayName("회원가입 실패 - 중복 아이디")
    void register_fail() throws Exception {
        given(loginService.register("testuser", "1234"))
                .willThrow(new IllegalArgumentException("이미 존재하는 아이디입니다."));

        mockMvc.perform(post("/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {
                                  "username": "testuser",
                                  "password": "1234"
                                }
                                """))
                .andExpect(status().isBadRequest())
                .andExpect(content().string("이미 존재하는 아이디입니다."));
    }

    @Test
    @DisplayName("로그인 성공")
    void login_success() throws Exception {
        given(loginService.login("testuser", "1234"))
                .willReturn(new Member("testuser", "1234"));

        mockMvc.perform(post("/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {
                                  "username": "testuser",
                                  "password": "1234"
                                }
                                """))
                .andExpect(status().isOk())
                .andExpect(content().string("로그인 성공"))
                .andExpect(request().sessionAttribute("loginMember", "testuser"));
    }

    @Test
    @DisplayName("로그아웃 성공")
    void logout_success() throws Exception {
        mockMvc.perform(post("/logout"))
                .andExpect(status().isOk())
                .andExpect(content().string("로그아웃 성공"));
    }
}
