package org.example.chatbot.dto;

import lombok.Builder;
import org.example.chatbot.entity.chat.ChatMessage;
import org.example.chatbot.entity.chat.MessageRole;

@Builder
public record ChatMessageFormDTO(String content, MessageRole role) {
    public ChatMessage toEntity(){
        return ChatMessage.builder()
                .content(content)
                .role(role)
                .build();
    }
}
