package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AiTitleService {
	private final ChatClient chatClient;

	// 첫 메시지를 바탕으로 10자 이내의 채팅방 제목 생성
	public String generateTitle(String firstMessage) {
		String prompt = "다음 질문을 바탕으로 채팅방 제목을 10자 이내로 요약해줘. 특수문자나 따옴표 없이 제목만 출력해:\n" + firstMessage;

		return this.chatClient.prompt()
				.user(prompt)
				.call()
				.content()
				.trim();
	}
}