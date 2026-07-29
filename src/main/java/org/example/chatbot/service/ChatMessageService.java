package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.entity.chat.ChatMessage;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.entity.chat.MessageRole;
import org.example.chatbot.repository.ChatMessageRepository;
import org.example.chatbot.repository.ChatRoomRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;


@Service
@RequiredArgsConstructor
public class ChatMessageService {
    private final ChatRoomRepository chatRoomRepository;
    private final ChatMessageRepository chatMessageRepository;

    public void save(Long roomId, String content, MessageRole role){
        ChatRoom room = chatRoomRepository.findById(roomId).orElseThrow();
        ChatMessage chatMessage = ChatMessage.builder()
                .content(content)
                .chatRoom(room)
                .createdAt(LocalDateTime.now())
                .role(role) // 👈 매개변수로 전달받은 Role 저장
                .build();

        chatMessageRepository.save(chatMessage);
    }

    public List<ChatMessage> findMessage(Long chatRoomId) {
        return chatMessageRepository.findByChatRoomId(chatRoomId);
    }
}
