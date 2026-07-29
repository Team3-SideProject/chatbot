package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatMessageFormDTO;
import org.example.chatbot.dto.ChatRoomFormDTO;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AiService {
	@Qualifier("openAiChatModel") // Bean 이름으로 타입 기반 의존성 주입된 것 중 필요한 걸 지정
	private final ChatModel chatModel;

	/**
	 * 1. ChatMessageFormDTO를 받아서 AI 대화 답장(content) 생성
	 */
	public String chat(ChatMessageFormDTO dto) {
		return chatModel.call(dto.content());
	}

	/**
	 * 2. ChatMessageFormDTO를 받아서 15자 이내의 짧은 제목(title) 생성
	 */
	public String generateTitle(ChatMessageFormDTO dto) {
		String prompt = "다음 질문의 핵심을 15자 이내의 짧은 제목으로 요약해줘 (부연설명 없이 제목만 출력):\n" + dto.content();
		return chatModel.call(prompt).trim();
	}
}