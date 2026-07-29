package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatMessageFormDTO;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AiChatService {
	private final ChatClient chatClient;

	// 1. ChatService에서 String 질문을 바로 넘길 때 사용하는 메서드 (추가)
	public String generateAnswer(String userContent) {
		return chatClient.prompt()
				.user(userContent)
				.call()
				.content();
	}
		// AI 본문 답변 생성
		public String content(ChatMessageFormDTO dto){
			return chatClient.prompt()
					.user(dto.content())
					.call()
					.content();
	}
}