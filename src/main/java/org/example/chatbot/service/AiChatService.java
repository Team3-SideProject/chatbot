package org.example.chatbot.service;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.stereotype.Service;

@Service
public class AiChatService {
	private final ChatModel chatModel; // openAI
	private final ChatClient chatClient;

	public AiChatService(ChatModel chatModel) {
		this.chatModel = chatModel;
		this.chatClient = ChatClient.builder(chatModel).build();
	}
}
