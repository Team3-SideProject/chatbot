package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatMessageFormDTO;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AiChatService {

	private final ChatClient chatClient;

	@Value("classpath:prompts/chat-system.txt")
	private Resource systemPromptResource;

	// 1. String 질문을 바로 받을 때
	public String generateAnswer(String userContent) {
		return chatClient.prompt()
				.system(systemPromptResource)
				.user(userContent)     // 👈 사용자 질문
				.call()
				.content();
	}

	// 2. DTO를 받을 때
	public String content(ChatMessageFormDTO dto) {
		return chatClient.prompt()
				.system(systemPromptResource)
				.user(dto.content())
				.call()
				.content();
	}
}