package org.example.chatbot.service;

import org.example.chatbot.entity.member.Member;
import org.example.chatbot.repository.MemberRepository;
import org.example.chatbot.security.PasswordHasher;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.BDDMockito.given;
import static org.mockito.Mockito.verify;

@ExtendWith(MockitoExtension.class)
class LoginServiceTest {

    @Mock
    private MemberRepository memberRepository;

    @Mock
    private PasswordHasher passwordHasher;

    @InjectMocks
    private LoginService loginService;

    @Test
    @DisplayName("회원가입 - 새 아이디면 저장된다")
    void register_success() {
        given(memberRepository.findByUsername("testuser")).willReturn(Optional.empty());
        given(passwordHasher.hash("1234")).willReturn("encoded-password");
        given(memberRepository.save(org.mockito.ArgumentMatchers.any(Member.class)))
                .willAnswer(invocation -> invocation.getArgument(0));

        Member saved = loginService.register("testuser", "1234");

        assertThat(saved.getUsername()).isEqualTo("testuser");
        assertThat(saved.getPassword()).isEqualTo("encoded-password");
        verify(memberRepository).save(org.mockito.ArgumentMatchers.any(Member.class));
    }

    @Test
    @DisplayName("회원가입 - 이미 존재하는 아이디면 예외가 발생한다")
    void register_fail_whenUsernameExists() {
        given(memberRepository.findByUsername("testuser"))
                .willReturn(Optional.of(new Member("testuser", "1234")));

        assertThatThrownBy(() -> loginService.register("testuser", "5678"))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("이미 존재하는 아이디입니다.");
    }

    @Test
    @DisplayName("로그인 - 아이디와 비밀번호가 맞으면 member를 반환한다")
    void login_success() {
        given(memberRepository.findByUsername("testuser"))
                .willReturn(Optional.of(new Member("testuser", "encoded-password")));
        given(passwordHasher.matches("1234", "encoded-password")).willReturn(true);

        Member member = loginService.login("testuser", "1234");

        assertThat(member.getUsername()).isEqualTo("testuser");
    }

    @Test
    @DisplayName("로그인 - 없는 아이디면 예외가 발생한다")
    void login_fail_whenUsernameMissing() {
        given(memberRepository.findByUsername("testuser")).willReturn(Optional.empty());

        assertThatThrownBy(() -> loginService.login("testuser", "1234"))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("존재하지 않는 아이디입니다.");
    }

    @Test
    @DisplayName("로그인 - 비밀번호가 틀리면 예외가 발생한다")
    void login_fail_whenPasswordMismatch() {
        given(memberRepository.findByUsername("testuser"))
                .willReturn(Optional.of(new Member("testuser", "encoded-password")));
        given(passwordHasher.matches("wrong", "encoded-password")).willReturn(false);

        assertThatThrownBy(() -> loginService.login("testuser", "wrong"))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("비밀번호가 일치하지 않습니다.");
    }
}
