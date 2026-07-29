package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.entity.chat.MessageRole;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatService {

    private final ChatMessageService chatMessageService;
    private final ChatRoomService chatRoomService;
    private final AiChatService aiChatService;
    private final AiTitleService aiTitleService;

    @Transactional
    public ChatRoom startChat(String content) {
        String title = aiTitleService.generateTitle(content);
        ChatRoom room = chatRoomService.createChatRoom(
                ChatRoom.builder()
                        .title(title)
                        .build()
        );
        sendMessage(room.getId(), content);

        return room;
    }

    @Transactional
    public String sendMessage(Long roomId, String content) {
        // 사용자(USER) 메시지 DB 저장
        chatMessageService.save(roomId, content, MessageRole.USER);
        // AI 답변 받기
        String aiAnswer = aiChatService.generateAnswer(content);
        // AI 답변 저장
        chatMessageService.save(roomId, aiAnswer, MessageRole.ASSISTANT);

        return aiAnswer;
    }
}