package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.entity.chat.MessageRole;
import org.example.chatbot.entity.member.Member;
import org.example.chatbot.repository.MemberRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatService {

    private final ChatMessageService chatMessageService;
    private final ChatRoomService chatRoomService;
    private final AiChatService aiChatService;
    private final AiTitleService aiTitleService;
    private final MemberRepository memberRepository;

    @Transactional
    public ChatRoom startChat(Long memberId, String content) {
        Member member = memberRepository.findById(memberId)
                .orElseThrow(() -> new IllegalArgumentException("회원을 찾을 수 없습니다"));
        String title = aiTitleService.generateTitle(content);
        ChatRoom room = chatRoomService.createChatRoom(
                ChatRoom.builder()
                        .title(title)
                        .member(member)
                        .build()
        );
        sendMessage(memberId, room.getId(), content);

        return room;
    }

    @Transactional
    public String sendMessage(Long memberId, Long roomId, String content) {
        ChatRoom room = chatRoomService.findByRoomIdAndMemberId(roomId, memberId);
        // 사용자(USER) 메시지 DB 저장
        chatMessageService.save(room, content, MessageRole.USER);
        // AI 답변 받기
        String aiAnswer = aiChatService.generateAnswer(room.getId(), content);
        // AI 답변 저장
        chatMessageService.save(room, aiAnswer, MessageRole.ASSISTANT);

        return aiAnswer;
    }
}
