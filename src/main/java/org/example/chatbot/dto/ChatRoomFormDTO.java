package org.example.chatbot.dto;

import lombok.Builder;
import org.example.chatbot.entity.chat.ChatRoom;


@Builder
public record ChatRoomFormDTO(Long id, String title) {
    public ChatRoom toEntity() {
        return ChatRoom.builder()
                .title(title)
                .build();
    }
}
