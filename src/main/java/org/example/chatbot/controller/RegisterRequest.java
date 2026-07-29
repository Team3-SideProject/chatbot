package org.example.chatbot.controller;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class RegisterRequest {
    private String username;
    private String password;
    // 필요한 경우 추가 필드 (예: email, nickname 등)
}
