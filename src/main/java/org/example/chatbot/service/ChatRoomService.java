package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatRoomFormDTO;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.repository.ChatMessageRepository;
import org.example.chatbot.repository.ChatRoomRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatRoomService {
    private final ChatRoomRepository chatRoomRepository;
    private final ChatMessageRepository chatMessageRepository;

    public List<ChatRoom> findAllChatRoom() {
        return chatRoomRepository.findAll();
    }

    public ChatRoom findByRoomId(Long roomId) {
        return chatRoomRepository.findById(roomId)
                .orElseThrow(()-> new IllegalArgumentException("채팅방을 찾을 수 없습니다"));
    }

    public ChatRoom createChatRoom(ChatRoom chatRoom) {
        return chatRoomRepository.save(chatRoom);
    }
}