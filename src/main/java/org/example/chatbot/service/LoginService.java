package org.example.chatbot.service;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.example.chatbot.entity.member.Member; // Corrected import path
import org.example.chatbot.repository.MemberRepository;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor

public class LoginService {
    private final MemberRepository memberRepository;

    @Transactional
    public Member login(String username, String password) {
        Member member = memberRepository.findByUsername(username)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 아이디입니다."));

        if (!member.getPassword().equals(password)) {
            throw new IllegalArgumentException("비밀번호가 일치하지 않습니다.");
        }
        return member;
        }
    }