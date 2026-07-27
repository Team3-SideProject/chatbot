package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.repository.ChatMessageRepository;
import org.example.chatbot.repository.ChatRoomRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatMessageService {
    private final ChatRoomRepository chatRoomRepository;
    private final ChatMessageRepository chatMessageRepository;

}
