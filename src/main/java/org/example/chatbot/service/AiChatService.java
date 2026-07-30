package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatMessageFormDTO;
import org.example.chatbot.dto.ChatRoomFormDTO;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.memory.ChatMemory;
import org.springframework.ai.openai.OpenAiChatOptions;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
@RequiredArgsConstructor
public class AiChatService {

	@Qualifier("inMemoryChatClient")
	private final ChatClient chatClient;

	@Qualifier("inMemoryChatMemory")
	private final ChatMemory chatMemory;

	@Value("classpath:prompts/chat-system.txt")
	private Resource systemPromptResource;

	// 1. String 질문을 바로 받을 때
	public String generateAnswer(Long roomId, String userContent) {
		String conversationId = String.valueOf(roomId);

		return chatClient.prompt()
				.system(systemPromptResource)
				.options(OpenAiChatOptions.builder()
						.extraBody(Map.of("include_reasoning", false)))
				.advisors(a -> a.param(ChatMemory.CONVERSATION_ID, conversationId))
				.user(userContent) // 👈 사용자 질문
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