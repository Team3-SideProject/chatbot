package org.example.chatbot.controller;

import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatMessageFormDTO;
import org.example.chatbot.dto.StartChatFormDTO;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.service.ChatMessageService;
import org.example.chatbot.service.ChatRoomService;
import org.example.chatbot.service.ChatService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequiredArgsConstructor
public class MainController {

    private final ChatRoomService chatRoomService;
    private final ChatMessageService chatMessageService;
    private final ChatService chatService;

    // 1. 메인 시작 화면 (http://localhost:8080/ -> index.jsp)
    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("chatRooms", chatRoomService.findAllChatRoom());
        return "index";
    }

    // 2. 주소창에 /chat/room으로 직접 진입할 때 (기본 채팅 화면)
    @GetMapping("/chat/room")
    public String chatRoomDefault(@RequestParam(required = false) String roomId, Model model) {
        model.addAttribute("chatRooms", chatRoomService.findAllChatRoom());

        // 쿼리 파라미터(roomId)가 넘어왔을 경우 (예: /chat/room?roomId=1)
        if (roomId != null && !roomId.startsWith("mock_")) {
            try {
                Long numericRoomId = Long.parseLong(roomId);
                ChatRoom currentRoom = chatRoomService.findByRoomId(numericRoomId);
                model.addAttribute("currentRoomId", numericRoomId);
                model.addAttribute("roomTitle", currentRoom != null ? currentRoom.getTitle() : "채팅방");
                model.addAttribute("messages", chatMessageService.findMessage(numericRoomId));
            } catch (NumberFormatException e) {
                // mock_1 같은 테스트용 문자열이 넘어온 경우 JSP의 <c:otherwise> 모의 데이터가 처리하도록 둠
            }
        }

        return "chat-room"; // chat-room.jsp 반환
    }

    // 3. 새 채팅 시작
    @PostMapping("/chat")
    public String startChat(@ModelAttribute StartChatFormDTO dto) {
        ChatRoom room = chatService.startChat(dto.content());
        return "redirect:/chat/room?roomId=" + room.getId() + "#bottom";
    }

    // 4. 메시지 전송
    @PostMapping("/chat/room/messages")
    public String sendMessage(@RequestParam Long roomId, @ModelAttribute ChatMessageFormDTO dto) {
        chatService.sendMessage(roomId, dto.content());
        return "redirect:/chat/room?roomId=" + roomId + "#bottom";
    }
}