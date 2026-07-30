package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.repository.ChatRoomRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatRoomService {
    private final ChatRoomRepository chatRoomRepository;

    public List<ChatRoom> findChatRoomsByMemberId(Long memberId) {
        return chatRoomRepository.findByMemberIdOrderByIdDesc(memberId);
    }

    public ChatRoom findByRoomIdAndMemberId(Long roomId, Long memberId) {
        return chatRoomRepository.findByIdAndMemberId(roomId, memberId)
                .orElseThrow(() -> new IllegalArgumentException("채팅방을 찾을 수 없습니다"));
    }

    public ChatRoom createChatRoom(ChatRoom chatRoom) {
        return chatRoomRepository.save(chatRoom);
    }
}
