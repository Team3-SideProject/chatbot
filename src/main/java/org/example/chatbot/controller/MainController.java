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
@RequestMapping
@RequiredArgsConstructor
public class MainController {
    private final ChatRoomService chatRoomService;
    private final ChatMessageService chatMessageService;
    private final ChatService chatService;

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/chat")
    public String chatList(Model model) {
        model.addAttribute("chatRooms", chatRoomService.findAllChatRoom());
        return "chat-room";
    }

    @PostMapping("/chat/room")
    public String startChat(@ModelAttribute StartChatFormDTO dto) {
        ChatRoom room = chatService.startChat(dto.content());
        return "redirect:/chat/room?roomId=" + room.getId();
    }

    @GetMapping({"/chat", "/chat/room"})
    public String chatRoom(@RequestParam(required = false) String roomId, Model model) {
        model.addAttribute("chatRooms", chatRoomService.findAllChatRoom());

        if (roomId == null || roomId.startsWith("mock_")) {
            return "chat-room";
        }

        Long numericRoomId;
        try {
            numericRoomId = Long.parseLong(roomId);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("잘못된 채팅방 ID입니다: " + roomId, e);
        }

        ChatRoom currentRoom = chatRoomService.findByRoomId(numericRoomId);
        model.addAttribute("currentRoom", currentRoom);
        model.addAttribute("currentRoomId", currentRoom.getId());
        model.addAttribute("roomTitle", currentRoom.getTitle());
        model.addAttribute("messages", chatMessageService.findMessage(numericRoomId));
        return "chat-room";
    }

    @PostMapping("/chat/room/messages")
    public String sendMessage(@RequestParam Long roomId, @ModelAttribute ChatMessageFormDTO dto) {
        chatService.sendMessage(roomId,dto.content());
        return "redirect:/chat/room?roomId=" + roomId + "#bottom";
    }
}
