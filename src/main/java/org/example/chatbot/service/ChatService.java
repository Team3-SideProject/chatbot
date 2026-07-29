package org.example.chatbot.service;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.StartChatFormDTO;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.entity.chat.MessageRole;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatService {

    @Qualifier("openAiChatModel") // Bean 이름으로 타입 기반 의존성 주입된 것 중 필요한 걸 지정
    private final ChatModel chatModel;

    private final ChatMessageService chatMessageService;
    private final ChatRoomService chatRoomService;

    @Transactional
    public ChatRoom startChat(String content){
        ChatRoom room = chatRoomService.createChatRoom(
                ChatRoom.builder()
                        .build()
        );
        sendMessage(room.getId(), content);

        return room;
    }

    @Transactional
    public void sendMessage(Long roomId,String content){
        // 1. 사용자(USER) 메시지 DB 저장
        chatMessageService.save(roomId, content, MessageRole.USER);

        // 2. OpenAI에 질문을 보내고 답변 받아오기 (★ 핵심!)
        String aiResponse = chatModel.call(content);

        // 3. AI(ASSISTANT)의 답변을 DB에 저장
        chatMessageService.save(roomId, aiResponse, MessageRole.ASSISTANT);
    }
}
