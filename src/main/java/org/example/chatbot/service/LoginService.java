package org.example.chatbot.service;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.example.chatbot.entity.member.Member;
import org.example.chatbot.repository.MemberRepository;
import org.springframework.stereotype.Service;
import org.example.chatbot.security.PasswordHasher;

@Service
@RequiredArgsConstructor
public class LoginService {
    private final MemberRepository memberRepository;
    private final PasswordHasher passwordHasher;

    @Transactional
    public Member login(String username, String password) {
        Member member = memberRepository.findByUsername(username)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 아이디입니다."));

        if (!passwordHasher.matches(password, member.getPassword())) {
            throw new IllegalArgumentException("비밀번호가 일치하지 않습니다.");
        }
        return member;
    }

    @Transactional
    public Member register(String username, String password) {
        if (memberRepository.findByUsername(username).isPresent()) {
            throw new IllegalArgumentException("이미 존재하는 아이디입니다.");
        }
        Member newMember = new Member(username, passwordHasher.hash(password));
        return memberRepository.save(newMember);
    }
}
