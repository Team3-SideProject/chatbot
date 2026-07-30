package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AiTitleService {

	private final ChatClient chatClient;

	// classpath:prompts/title-system.st 읽어오기
	@Value("classpath:prompts/title-system.txt")
	private Resource titleSystemPromptResource;

	public String generateTitle(String firstMessage) {
		return this.chatClient.prompt()
				.system(titleSystemPromptResource) // 👈 생성 규칙 지시
				.user(firstMessage)          // 👈 요약할 대상 질문만 전달
				.call()
				.content()
				.trim();
	}
}